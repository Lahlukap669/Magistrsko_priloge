CREATE OR REPLACE PACKAGE PKG_TRAINING_CALCULATOR AS
    
    TYPE t_day_array IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    
    PROCEDURE get_training_parameters(
        p_difficulty IN NUMBER,
        p_frequency OUT NUMBER,
        p_duration OUT NUMBER,
        p_easier_first OUT BOOLEAN
    );
    
    FUNCTION is_active_rest_week(p_week_number IN NUMBER) RETURN BOOLEAN;
    
    FUNCTION get_training_days(p_frequency IN NUMBER) RETURN t_day_array;
    
END PKG_TRAINING_CALCULATOR;
/

CREATE OR REPLACE PACKAGE BODY PKG_TRAINING_CALCULATOR AS

    PROCEDURE get_training_parameters(
        p_difficulty IN NUMBER,
        p_frequency OUT NUMBER,
        p_duration OUT NUMBER,
        p_easier_first OUT BOOLEAN
    ) IS
    BEGIN
        CASE p_difficulty
            WHEN 1 THEN p_frequency := 2; p_duration := 45; p_easier_first := TRUE;   -- Fixed: 70->45
            WHEN 2 THEN p_frequency := 2; p_duration := 60; p_easier_first := FALSE;  -- Fixed: 90->60
            WHEN 3 THEN p_frequency := 3; p_duration := 45; p_easier_first := TRUE;   -- Fixed: 70->45
            WHEN 4 THEN p_frequency := 3; p_duration := 60; p_easier_first := FALSE;  -- Fixed: 90->60
            WHEN 5 THEN p_frequency := 4; p_duration := 45; p_easier_first := TRUE;   -- Fixed: 70->45
            WHEN 6 THEN p_frequency := 4; p_duration := 60; p_easier_first := FALSE;  -- Fixed: 90->60
            WHEN 7 THEN p_frequency := 5; p_duration := 45; p_easier_first := TRUE;   -- Fixed: 70->45
            WHEN 8 THEN p_frequency := 5; p_duration := 60; p_easier_first := FALSE;  -- Fixed: 90->60
            WHEN 9 THEN p_frequency := 6; p_duration := 45; p_easier_first := TRUE;   -- Fixed: 70->45
            WHEN 10 THEN p_frequency := 6; p_duration := 60; p_easier_first := FALSE; -- Fixed: 90->60
        END CASE;
    END get_training_parameters;

    FUNCTION is_active_rest_week(p_week_number IN NUMBER) RETURN BOOLEAN IS
    BEGIN
        RETURN (MOD(p_week_number, 3) = 0);
    END is_active_rest_week;

    FUNCTION get_training_days(p_frequency IN NUMBER) RETURN t_day_array IS
        v_days t_day_array;
    BEGIN
        CASE p_frequency
            WHEN 2 THEN v_days(1) := 2; v_days(2) := 5;
            WHEN 3 THEN v_days(1) := 1; v_days(2) := 3; v_days(3) := 5;
            WHEN 4 THEN v_days(1) := 1; v_days(2) := 2; v_days(3) := 4; v_days(4) := 5;
            WHEN 5 THEN v_days(1) := 1; v_days(2) := 2; v_days(3) := 3; v_days(4) := 4; v_days(5) := 5;
            WHEN 6 THEN v_days(1) := 1; v_days(2) := 2; v_days(3) := 3; v_days(4) := 4; v_days(5) := 5; v_days(6) := 6;
        END CASE;
        
        RETURN v_days;
    END get_training_days;

END PKG_TRAINING_CALCULATOR;
/





CREATE OR REPLACE PACKAGE PKG_EXERCISE_SELECTOR AS
    
    TYPE t_exercise_array IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    TYPE t_muscle_group_days IS TABLE OF NUMBER INDEX BY VARCHAR2(50);
    TYPE t_motor_ability_usage IS TABLE OF NUMBER INDEX BY VARCHAR2(255);
    TYPE t_muscle_group_session IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    
    FUNCTION get_exercises_for_method_with_constraints(
        p_method_id IN NUMBER,
        p_easier_exercises_first IN BOOLEAN DEFAULT TRUE,
        p_target_duration IN NUMBER DEFAULT 90,
        p_used_motor_abilities_today IN OUT t_motor_ability_usage,
        p_muscle_group_usage_week IN OUT t_muscle_group_days,
        p_current_day IN NUMBER DEFAULT 1
    ) RETURN t_exercise_array;
    
    FUNCTION calculate_muscle_group_size(p_exercise_id IN NUMBER) RETURN NUMBER;
    
    FUNCTION get_exercise_motor_ability(p_exercise_id IN NUMBER) RETURN VARCHAR2;
    
    FUNCTION has_gibljivost_exercises(p_method_ids IN PKG_PERIODIZATION_BUILDER.t_number_array) RETURN BOOLEAN;
    
    FUNCTION get_main_muscle_groups_stretch_exercise RETURN NUMBER;
    FUNCTION get_all_muscle_groups_stretch_exercise RETURN NUMBER;
    
    FUNCTION is_restricted_motor_ability(p_motor_ability IN VARCHAR2) RETURN BOOLEAN;
    
    FUNCTION can_add_muscle_groups(
        p_exercise_id IN NUMBER,
        p_muscle_group_usage_week IN t_muscle_group_days,
        p_current_day IN NUMBER
    ) RETURN BOOLEAN;
    
    -- NEW: Additional functions for Koordinacija handling
    FUNCTION get_method_motor_ability(p_method_id IN NUMBER) RETURN VARCHAR2;
    
    FUNCTION get_koordinacija_exercise_for_method(
        p_koordinacija_method_id IN NUMBER,
        p_target_method_id IN NUMBER,
        p_easier_exercises_first IN BOOLEAN DEFAULT TRUE
    ) RETURN NUMBER;
    
END PKG_EXERCISE_SELECTOR;
/

CREATE OR REPLACE PACKAGE BODY PKG_EXERCISE_SELECTOR AS

    FUNCTION get_exercise_motor_ability(p_exercise_id IN NUMBER) RETURN VARCHAR2 IS
        v_motor_ability VARCHAR2(255);
    BEGIN
        SELECT ma.motor_ability
        INTO v_motor_ability
        FROM motor_abilities ma
        JOIN methods m ON ma.id = m.motor_ability_id
        JOIN exercises e ON m.id = e.method_id
        WHERE e.id = p_exercise_id;
        
        RETURN v_motor_ability;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_exercise_motor_ability;

    -- NEW: Function to get method motor ability
    FUNCTION get_method_motor_ability(p_method_id IN NUMBER) RETURN VARCHAR2 IS
        v_motor_ability VARCHAR2(255);
    BEGIN
        SELECT ma.motor_ability
        INTO v_motor_ability
        FROM motor_abilities ma
        JOIN methods m ON ma.id = m.motor_ability_id
        WHERE m.id = p_method_id;
        
        RETURN v_motor_ability;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_method_motor_ability;

    -- NEW: Function to get koordinacija exercise for other methods
    FUNCTION get_koordinacija_exercise_for_method(
        p_koordinacija_method_id IN NUMBER,
        p_target_method_id IN NUMBER,
        p_easier_exercises_first IN BOOLEAN DEFAULT TRUE
    ) RETURN NUMBER IS
        
        v_exercise_id NUMBER;
        
        CURSOR c_koordinacija_exercises IS
            SELECT e.id
            FROM exercises e
            JOIN methods m ON e.method_id = m.id
            JOIN motor_abilities ma ON m.motor_ability_id = ma.id
            WHERE e.method_id = p_koordinacija_method_id
            AND UPPER(ma.motor_ability) LIKE '%KOORDINACIJA%'
            ORDER BY 
                CASE 
                    WHEN p_easier_exercises_first THEN e.difficulty 
                    ELSE -e.difficulty 
                END
            FETCH FIRST 1 ROWS ONLY;
        
    BEGIN
        OPEN c_koordinacija_exercises;
        FETCH c_koordinacija_exercises INTO v_exercise_id;
        CLOSE c_koordinacija_exercises;
        
        RETURN v_exercise_id;
    EXCEPTION
        WHEN OTHERS THEN
            IF c_koordinacija_exercises%ISOPEN THEN
                CLOSE c_koordinacija_exercises;
            END IF;
            RETURN NULL;
    END get_koordinacija_exercise_for_method;

    FUNCTION is_restricted_motor_ability(p_motor_ability IN VARCHAR2) RETURN BOOLEAN IS
    BEGIN
        -- Only one exercise per day for these motor abilities
        RETURN (UPPER(p_motor_ability) LIKE '%VZDRŽLJIVOST%' OR 
                UPPER(p_motor_ability) LIKE '%HITROST%' OR 
                UPPER(p_motor_ability) LIKE '%GIBLJIVOST%' OR
                UPPER(p_motor_ability) LIKE '%KOORDINACIJA%');
    END is_restricted_motor_ability;

    FUNCTION has_gibljivost_exercises(p_method_ids IN PKG_PERIODIZATION_BUILDER.t_number_array) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        FOR i IN 1..p_method_ids.COUNT LOOP
            SELECT COUNT(*)
            INTO v_count
            FROM exercises e
            JOIN methods m ON e.method_id = m.id
            JOIN motor_abilities ma ON m.motor_ability_id = ma.id
            WHERE m.id = p_method_ids(i)
            AND UPPER(ma.motor_ability) LIKE '%GIBLJIVOST%';
            
            IF v_count > 0 THEN
                RETURN TRUE;
            END IF;
        END LOOP;
        
        RETURN FALSE;
    END has_gibljivost_exercises;

    FUNCTION can_add_muscle_groups(
        p_exercise_id IN NUMBER,
        p_muscle_group_usage_week IN t_muscle_group_days,
        p_current_day IN NUMBER
    ) RETURN BOOLEAN IS
        
        v_muscle_groups t_exercise_array;
        v_key VARCHAR2(50);
        v_sessions_used NUMBER;
        
    BEGIN
        -- Get muscle groups for this exercise
        SELECT mge.muscle_group_id BULK COLLECT INTO v_muscle_groups
        FROM muscle_groups_exercises mge
        WHERE mge.exercise_id = p_exercise_id;
        
        -- Check each muscle group
        FOR i IN 1..v_muscle_groups.COUNT LOOP
            v_sessions_used := 0;
            
            -- Count how many sessions this week already used this muscle group
            FOR day_num IN 1..7 LOOP
                v_key := v_muscle_groups(i) || '_' || day_num;
                IF p_muscle_group_usage_week.EXISTS(v_key) THEN
                    v_sessions_used := v_sessions_used + p_muscle_group_usage_week(v_key);
                END IF;
            END LOOP;
            
            -- Max 2 sessions per week per muscle group
            IF v_sessions_used >= 2 THEN
                RETURN FALSE;
            END IF;
        END LOOP;
        
        RETURN TRUE;
    END can_add_muscle_groups;

    -- CORRECTED: Fixed motor ability restriction for Koordinacija
    FUNCTION get_exercises_for_method_with_constraints(
        p_method_id IN NUMBER,
        p_easier_exercises_first IN BOOLEAN DEFAULT TRUE,
        p_target_duration IN NUMBER DEFAULT 90,
        p_used_motor_abilities_today IN OUT t_motor_ability_usage,
        p_muscle_group_usage_week IN OUT t_muscle_group_days,
        p_current_day IN NUMBER DEFAULT 1
    ) RETURN t_exercise_array IS
        
        v_exercise_ids t_exercise_array;
        v_total_duration NUMBER := 0;
        v_counter NUMBER := 1;
        v_can_add_exercise BOOLEAN;
        v_exercise_motor_ability VARCHAR2(255);
        v_muscle_groups t_exercise_array;
        v_key VARCHAR2(50);
        v_muscle_group_session_count t_muscle_group_session;
        
        CURSOR c_exercises IS
            SELECT e.id, e.difficulty, 
                PKG_EXERCISE_SELECTOR.calculate_muscle_group_size(e.id) as muscle_size,
                NVL(m.duration_min, 5) as duration_min
            FROM exercises e
            JOIN methods m ON e.method_id = m.id
            WHERE e.method_id = p_method_id
            ORDER BY 
                muscle_size DESC, -- PRIMARY: Biggest muscle groups first
                CASE 
                    WHEN p_easier_exercises_first THEN e.difficulty 
                    ELSE -e.difficulty 
                END; -- FIXED: Use negative value for descending order
        
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Selecting exercises for method: ' || p_method_id || ', target duration: ' || p_target_duration);
        
        FOR rec IN c_exercises LOOP
            v_can_add_exercise := TRUE;
            v_exercise_motor_ability := get_exercise_motor_ability(rec.id);
            
            DBMS_OUTPUT.PUT_LINE('  Evaluating exercise ' || rec.id || ' (motor ability: ' || v_exercise_motor_ability || ', muscle size: ' || rec.muscle_size || ', difficulty: ' || rec.difficulty || ')');
            
            -- CORRECTED: Check motor ability restriction with special handling for Koordinacija
            IF is_restricted_motor_ability(v_exercise_motor_ability) THEN
                -- Special case: For Koordinacija, only method_id=69 can have multiple exercises per day
                IF UPPER(v_exercise_motor_ability) LIKE '%KOORDINACIJA%' THEN
                    -- Only allow multiple Koordinacija exercises for method_id=69
                    IF p_method_id != 69 AND p_used_motor_abilities_today.EXISTS(UPPER(v_exercise_motor_ability)) THEN
                        v_can_add_exercise := FALSE;
                        DBMS_OUTPUT.PUT_LINE('    BLOCKED: Koordinacija already used today (method_id=' || p_method_id || ' != 69)');
                    END IF;
                ELSE
                    -- For other restricted abilities (Vzdržljivost, Hitrost, Gibljivost), normal restriction applies
                    IF p_used_motor_abilities_today.EXISTS(UPPER(v_exercise_motor_ability)) THEN
                        v_can_add_exercise := FALSE;
                        DBMS_OUTPUT.PUT_LINE('    BLOCKED: Motor ability ' || v_exercise_motor_ability || ' already used today');
                    END IF;
                END IF;
            END IF;
            
            -- Check muscle group constraints (max 2 sessions per week) - ONLY FOR MOČ EXERCISES
            IF v_can_add_exercise AND UPPER(v_exercise_motor_ability) LIKE '%MOČ%' THEN
                IF NOT can_add_muscle_groups(rec.id, p_muscle_group_usage_week, p_current_day) THEN
                    v_can_add_exercise := FALSE;
                    DBMS_OUTPUT.PUT_LINE('    BLOCKED: Muscle group frequency constraint (Moč only)');
                END IF;
            END IF;
            
            -- Check session muscle group limit (max 3 times per session) - ONLY FOR MOČ EXERCISES
            IF v_can_add_exercise AND UPPER(v_exercise_motor_ability) LIKE '%MOČ%' THEN
                SELECT mge.muscle_group_id BULK COLLECT INTO v_muscle_groups
                FROM muscle_groups_exercises mge
                WHERE mge.exercise_id = rec.id;
                
                FOR i IN 1..v_muscle_groups.COUNT LOOP
                    IF v_muscle_group_session_count.EXISTS(v_muscle_groups(i)) THEN
                        IF v_muscle_group_session_count(v_muscle_groups(i)) >= 3 THEN
                            v_can_add_exercise := FALSE;
                            DBMS_OUTPUT.PUT_LINE('    BLOCKED: Muscle group ' || v_muscle_groups(i) || ' already used 3 times in this session (Moč only)');
                            EXIT;
                        END IF;
                    END IF;
                END LOOP;
            ELSE
                -- For non-Moč exercises, still get muscle groups for tracking but don't apply constraints
                SELECT mge.muscle_group_id BULK COLLECT INTO v_muscle_groups
                FROM muscle_groups_exercises mge
                WHERE mge.exercise_id = rec.id;
            END IF;
            
            -- Add exercise if all constraints pass
            IF v_can_add_exercise THEN
                v_exercise_ids(v_counter) := rec.id;
                v_counter := v_counter + 1;
                v_total_duration := v_total_duration + rec.duration_min;
                
                DBMS_OUTPUT.PUT_LINE('    ADDED: Exercise ' || rec.id || ' (total duration: ' || v_total_duration || ')');
                
                -- Update motor ability usage
                IF is_restricted_motor_ability(v_exercise_motor_ability) THEN
                    p_used_motor_abilities_today(UPPER(v_exercise_motor_ability)) := 1;
                END IF;
                
                -- Update muscle group usage tracking - ONLY FOR MOČ EXERCISES
                IF UPPER(v_exercise_motor_ability) LIKE '%MOČ%' THEN
                    FOR i IN 1..v_muscle_groups.COUNT LOOP
                        v_key := v_muscle_groups(i) || '_' || p_current_day;
                        IF p_muscle_group_usage_week.EXISTS(v_key) THEN
                            p_muscle_group_usage_week(v_key) := p_muscle_group_usage_week(v_key) + 1;
                        ELSE
                            p_muscle_group_usage_week(v_key) := 1;
                        END IF;
                        
                        -- Update session count
                        IF v_muscle_group_session_count.EXISTS(v_muscle_groups(i)) THEN
                            v_muscle_group_session_count(v_muscle_groups(i)) := v_muscle_group_session_count(v_muscle_groups(i)) + 1;
                        ELSE
                            v_muscle_group_session_count(v_muscle_groups(i)) := 1;
                        END IF;
                    END LOOP;
                END IF;
                
                EXIT WHEN v_total_duration >= (p_target_duration - 10);
            END IF;
        END LOOP;
        
        DBMS_OUTPUT.PUT_LINE('Selected ' || v_exercise_ids.COUNT || ' exercises for method ' || p_method_id);
        RETURN v_exercise_ids;
    END get_exercises_for_method_with_constraints;

    FUNCTION calculate_muscle_group_size(p_exercise_id IN NUMBER) RETURN NUMBER IS
        v_total_size NUMBER := 0;
    BEGIN
        SELECT NVL(SUM(mg.size_of_muscle_group), 0)
        INTO v_total_size
        FROM muscle_groups mg
        JOIN muscle_groups_exercises mge ON mg.id = mge.muscle_group_id
        WHERE mge.exercise_id = p_exercise_id;
        
        RETURN v_total_size;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 0;
    END calculate_muscle_group_size;

    FUNCTION get_main_muscle_groups_stretch_exercise RETURN NUMBER IS
        v_exercise_id NUMBER;
    BEGIN
        SELECT id INTO v_exercise_id
        FROM exercises
        WHERE UPPER(exercise) LIKE '%RAZTEG GLAVNIH MI%I%NIH SKUPIN%'
        AND ROWNUM = 1;
        
        RETURN v_exercise_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_main_muscle_groups_stretch_exercise;

    FUNCTION get_all_muscle_groups_stretch_exercise RETURN NUMBER IS
        v_exercise_id NUMBER;
    BEGIN
        SELECT id INTO v_exercise_id
        FROM exercises
        WHERE UPPER(exercise) LIKE '%RAZTEG VSEH MI%I%NIH SKUPIN%'
        AND ROWNUM = 1;
        
        RETURN v_exercise_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_all_muscle_groups_stretch_exercise;

END PKG_EXERCISE_SELECTOR;
/












CREATE OR REPLACE PACKAGE PKG_PERIODIZATION_BUILDER AS
    -- Type definitions for parameter arrays
    TYPE t_number_array IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    TYPE t_varchar_array IS TABLE OF VARCHAR2(1000) INDEX BY PLS_INTEGER;
    
    -- Main procedure to create complete periodization
    PROCEDURE create_periodization(
        p_athlete_id IN NUMBER,
        p_trainer_id IN NUMBER,
        p_difficulty IN NUMBER, -- 1-10
        p_competition_date IN DATE,
        p_mesocycle_lengths IN VARCHAR2,
        p_method_ids IN VARCHAR2,
        p_periodization_name IN VARCHAR2 DEFAULT 'Auto-Generated Plan'
    );
    
    -- Helper function to parse comma-separated values
    FUNCTION parse_csv_to_array(p_csv IN VARCHAR2) RETURN t_number_array;
    
    -- Helper function to parse mesocycle methods (pipe-separated)
    FUNCTION parse_mesocycle_methods(p_method_string IN VARCHAR2) RETURN t_varchar_array;
    
    -- Helper function to validate inputs
    FUNCTION validate_inputs(
        p_difficulty IN NUMBER,
        p_mesocycle_lengths IN VARCHAR2,
        p_method_ids IN VARCHAR2
    ) RETURN BOOLEAN;
    
END PKG_PERIODIZATION_BUILDER;
/

CREATE OR REPLACE PACKAGE BODY PKG_PERIODIZATION_BUILDER AS

    FUNCTION parse_csv_to_array(p_csv IN VARCHAR2) RETURN t_number_array IS
        v_array t_number_array;
        v_start NUMBER := 1;
        v_pos NUMBER;
        v_counter NUMBER := 1;
        v_value VARCHAR2(100);
    BEGIN
        IF p_csv IS NULL OR TRIM(p_csv) IS NULL THEN
            RETURN v_array;
        END IF;
        
        v_pos := INSTR(p_csv, ',', v_start);
        WHILE v_pos > 0 LOOP
            v_value := TRIM(SUBSTR(p_csv, v_start, v_pos - v_start));
            IF v_value IS NOT NULL THEN
                v_array(v_counter) := TO_NUMBER(v_value);
                v_counter := v_counter + 1;
            END IF;
            v_start := v_pos + 1;
            v_pos := INSTR(p_csv, ',', v_start);
        END LOOP;
        
        v_value := TRIM(SUBSTR(p_csv, v_start));
        IF v_value IS NOT NULL THEN
            v_array(v_counter) := TO_NUMBER(v_value);
        END IF;
        
        RETURN v_array;
    END parse_csv_to_array;

    FUNCTION parse_mesocycle_methods(p_method_string IN VARCHAR2) RETURN t_varchar_array IS
        v_mesocycle_methods t_varchar_array;
        v_start NUMBER := 1;
        v_pos NUMBER;
        v_counter NUMBER := 1;
        v_value VARCHAR2(1000);
    BEGIN
        IF p_method_string IS NULL OR TRIM(p_method_string) IS NULL THEN
            RETURN v_mesocycle_methods;
        END IF;
        
        v_pos := INSTR(p_method_string, '|', v_start);
        WHILE v_pos > 0 LOOP
            v_value := TRIM(SUBSTR(p_method_string, v_start, v_pos - v_start));
            IF v_value IS NOT NULL THEN
                v_mesocycle_methods(v_counter) := v_value;
                v_counter := v_counter + 1;
            END IF;
            v_start := v_pos + 1;
            v_pos := INSTR(p_method_string, '|', v_start);
        END LOOP;
        
        v_value := TRIM(SUBSTR(p_method_string, v_start));
        IF v_value IS NOT NULL THEN
            v_mesocycle_methods(v_counter) := v_value;
        END IF;
        
        RETURN v_mesocycle_methods;
    END parse_mesocycle_methods;

    FUNCTION validate_inputs(
        p_difficulty IN NUMBER,
        p_mesocycle_lengths IN VARCHAR2,
        p_method_ids IN VARCHAR2
    ) RETURN BOOLEAN IS
        v_mesocycle_count NUMBER;
        v_method_mesocycles_count NUMBER;
        v_mesocycle_array t_number_array;
        v_method_array t_varchar_array;
    BEGIN
        IF p_difficulty < 1 OR p_difficulty > 10 THEN
            RETURN FALSE;
        END IF;
        
        BEGIN
            v_mesocycle_array := parse_csv_to_array(p_mesocycle_lengths);
            v_method_array := parse_mesocycle_methods(p_method_ids);
            
            v_mesocycle_count := v_mesocycle_array.COUNT;
            v_method_mesocycles_count := v_method_array.COUNT;
            
            IF v_mesocycle_count != v_method_mesocycles_count OR v_mesocycle_count > 15 OR v_mesocycle_count = 0 THEN
                RETURN FALSE;
            END IF;
            
        EXCEPTION
            WHEN OTHERS THEN
                RETURN FALSE;
        END;
        
        RETURN TRUE;
    END validate_inputs;

    PROCEDURE create_periodization(
        p_athlete_id IN NUMBER,
        p_trainer_id IN NUMBER,
        p_difficulty IN NUMBER,
        p_competition_date IN DATE,
        p_mesocycle_lengths IN VARCHAR2,
        p_method_ids IN VARCHAR2,
        p_periodization_name IN VARCHAR2 DEFAULT 'Auto-Generated Plan'
    ) IS
        v_periodization_id NUMBER;
        v_competition_id NUMBER;
        v_start_date DATE;
        v_end_date DATE;
        v_training_frequency NUMBER;
        v_training_duration NUMBER;
        v_easier_exercises_first BOOLEAN;
        v_mesocycle_lengths_array t_number_array;
        v_mesocycle_methods_array t_varchar_array;
        v_total_weeks NUMBER := 0;
        v_current_monday DATE;
        v_global_microcycle_num NUMBER := 0;
        v_competition_sunday DATE;
        
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Starting periodization creation...');
        
        IF NOT validate_inputs(p_difficulty, p_mesocycle_lengths, p_method_ids) THEN
            RAISE_APPLICATION_ERROR(-20001, 'Invalid input parameters');
        END IF;
        
        v_mesocycle_lengths_array := parse_csv_to_array(p_mesocycle_lengths);
        v_mesocycle_methods_array := parse_mesocycle_methods(p_method_ids);
        
        PKG_TRAINING_CALCULATOR.get_training_parameters(
            p_difficulty => p_difficulty,
            p_frequency => v_training_frequency,
            p_duration => v_training_duration,
            p_easier_first => v_easier_exercises_first
        );
        
        -- Calculate total weeks from all mesocycles (must be integer)
        FOR i IN 1..v_mesocycle_lengths_array.COUNT LOOP
            v_total_weeks := v_total_weeks + v_mesocycle_lengths_array(i);
        END LOOP;
        
        -- Calculate competition Sunday (end date will always fall on Sunday)
        v_competition_sunday := p_competition_date;
        WHILE TO_CHAR(v_competition_sunday, 'D') != '1' LOOP -- Find next Sunday
            v_competition_sunday := v_competition_sunday + 1;
        END LOOP;
        
        v_end_date := v_competition_sunday;
        
        -- Calculate start date: go back exact total weeks from competition Sunday
        v_start_date := v_competition_sunday - (v_total_weeks * 7);
        
        -- Find the Monday of start week
        v_current_monday := v_start_date;
        WHILE TO_CHAR(v_current_monday, 'D') != '2' LOOP -- Find Monday
            v_current_monday := v_current_monday - 1;
        END LOOP;
        
        DBMS_OUTPUT.PUT_LINE('Total weeks: ' || v_total_weeks);
        DBMS_OUTPUT.PUT_LINE('Start date (Monday): ' || TO_CHAR(v_current_monday, 'YYYY-MM-DD'));
        DBMS_OUTPUT.PUT_LINE('End date (Sunday): ' || TO_CHAR(v_end_date, 'YYYY-MM-DD'));
        DBMS_OUTPUT.PUT_LINE('Competition date: ' || TO_CHAR(p_competition_date, 'YYYY-MM-DD'));
        
        -- Create main periodization record with difficulty
        INSERT INTO periodizations (
            athlete_id, trainer_id, periodization_name, date_from, date_to, difficulty
        ) VALUES (
            p_athlete_id, p_trainer_id, p_periodization_name, 
            CAST(v_current_monday AS TIMESTAMP WITH TIME ZONE),
            CAST(v_end_date AS TIMESTAMP WITH TIME ZONE),
            p_difficulty
        ) RETURNING id INTO v_periodization_id;
        
        -- Create competition record
        INSERT INTO competitions (
            periodization_id, competition_name, competition_date
        ) VALUES (
            v_periodization_id, 'Main Competition', p_competition_date
        ) RETURNING id INTO v_competition_id;
        
        -- Create mesocycles and microcycles
        FOR i IN 1..v_mesocycle_lengths_array.COUNT LOOP
            PKG_MESOCYCLE_MANAGER.create_mesocycle_with_multiple_methods(
                p_periodization_id => v_periodization_id,
                p_mesocycle_number => i,
                p_microcycle_count => v_mesocycle_lengths_array(i),
                p_method_ids_csv => v_mesocycle_methods_array(i),
                p_start_monday => v_current_monday,
                p_training_frequency => v_training_frequency,
                p_training_duration => v_training_duration,
                p_easier_exercises_first => v_easier_exercises_first,
                p_starting_microcycle_num => v_global_microcycle_num
            );
            
            v_global_microcycle_num := v_global_microcycle_num + v_mesocycle_lengths_array(i);
            v_current_monday := v_current_monday + (v_mesocycle_lengths_array(i) * 7);
        END LOOP;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Periodization creation completed successfully!');
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Error in create_periodization: ' || SQLERRM);
            RAISE;
    END create_periodization;

END PKG_PERIODIZATION_BUILDER;
/




CREATE OR REPLACE PACKAGE PKG_MESOCYCLE_MANAGER AS
    
    PROCEDURE create_mesocycle_with_multiple_methods(
        p_periodization_id IN NUMBER,
        p_mesocycle_number IN NUMBER,
        p_microcycle_count IN NUMBER,
        p_method_ids_csv IN VARCHAR2,
        p_start_monday IN DATE,
        p_training_frequency IN NUMBER,
        p_training_duration IN NUMBER,
        p_easier_exercises_first IN BOOLEAN,
        p_starting_microcycle_num IN NUMBER
    );
    
    PROCEDURE create_individual_microcycle(
        p_mesocycle_id IN NUMBER,
        p_microcycle_start_monday IN DATE,
        p_microcycle_num IN NUMBER,
        p_method_ids IN PKG_PERIODIZATION_BUILDER.t_number_array,
        p_training_frequency IN NUMBER,
        p_training_duration IN NUMBER,
        p_easier_exercises_first IN BOOLEAN,
        p_is_active_rest IN BOOLEAN DEFAULT FALSE
    );
    
    FUNCTION distribute_methods_by_frequency(
        p_method_ids IN PKG_PERIODIZATION_BUILDER.t_number_array,
        p_training_frequency IN NUMBER,
        p_easier_exercises_first IN BOOLEAN
    ) RETURN PKG_PERIODIZATION_BUILDER.t_varchar_array;
    
END PKG_MESOCYCLE_MANAGER;
/

CREATE OR REPLACE PACKAGE BODY PKG_MESOCYCLE_MANAGER AS

    PROCEDURE create_mesocycle_with_multiple_methods(
        p_periodization_id IN NUMBER,
        p_mesocycle_number IN NUMBER,
        p_microcycle_count IN NUMBER,
        p_method_ids_csv IN VARCHAR2,
        p_start_monday IN DATE,
        p_training_frequency IN NUMBER,
        p_training_duration IN NUMBER,
        p_easier_exercises_first IN BOOLEAN,
        p_starting_microcycle_num IN NUMBER
    ) IS
        v_mesocycle_id NUMBER;
        v_current_monday DATE;
        v_current_microcycle_num NUMBER;
        v_is_active_rest BOOLEAN;
        v_method_ids PKG_PERIODIZATION_BUILDER.t_number_array;
        
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Creating mesocycle ' || p_mesocycle_number || ' with methods: ' || p_method_ids_csv);
        
        v_method_ids := PKG_PERIODIZATION_BUILDER.parse_csv_to_array(p_method_ids_csv);
        
        INSERT INTO mesocycles (
            periodization_id, number_of_microcycles
        ) VALUES (
            p_periodization_id, p_microcycle_count
        ) RETURNING id INTO v_mesocycle_id;
        
        v_current_monday := p_start_monday;
        v_current_microcycle_num := p_starting_microcycle_num;
        
        FOR i IN 1..p_microcycle_count LOOP
            v_current_microcycle_num := v_current_microcycle_num + 1;
            
            -- Check if this week should have active rest
            v_is_active_rest := PKG_TRAINING_CALCULATOR.is_active_rest_week(v_current_microcycle_num);
            
            DBMS_OUTPUT.PUT_LINE('Creating microcycle ' || v_current_microcycle_num || ' (Active rest: ' || CASE WHEN v_is_active_rest THEN 'YES' ELSE 'NO' END || ')');
            
            create_individual_microcycle(
                p_mesocycle_id => v_mesocycle_id,
                p_microcycle_start_monday => v_current_monday,
                p_microcycle_num => v_current_microcycle_num,
                p_method_ids => v_method_ids,
                p_training_frequency => p_training_frequency,
                p_training_duration => p_training_duration,
                p_easier_exercises_first => p_easier_exercises_first,
                p_is_active_rest => v_is_active_rest
            );
            
            -- Move to next Monday
            v_current_monday := v_current_monday + 7;
        END LOOP;
        
    END create_mesocycle_with_multiple_methods;

    -- CORRECTED: Limit each method to maximum 2 times per week
    FUNCTION distribute_methods_by_frequency(
        p_method_ids IN PKG_PERIODIZATION_BUILDER.t_number_array,
        p_training_frequency IN NUMBER,
        p_easier_exercises_first IN BOOLEAN
    ) RETURN PKG_PERIODIZATION_BUILDER.t_varchar_array IS
        
        v_method_sessions PKG_PERIODIZATION_BUILDER.t_varchar_array;
        v_method_usage_count PKG_PERIODIZATION_BUILDER.t_number_array; -- Track how many times each method is used
        v_filtered_methods PKG_PERIODIZATION_BUILDER.t_number_array;
        v_filtered_count NUMBER := 0;
        v_method_motor_ability VARCHAR2(255);
        v_current_session NUMBER := 1;
        v_round NUMBER := 1;
        v_methods_added_this_round NUMBER;
        
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Distributing methods for ' || p_training_frequency || ' sessions/week (max 2 times per method)');
        
        -- Filter out Koordinacija methods (except method_id=69) from normal distribution
        FOR i IN 1..p_method_ids.COUNT LOOP
            v_method_motor_ability := PKG_EXERCISE_SELECTOR.get_method_motor_ability(p_method_ids(i));
            
            -- Include method if it's NOT Koordinacija OR if it's method_id=69
            IF NOT (UPPER(v_method_motor_ability) LIKE '%KOORDINACIJA%') OR p_method_ids(i) = 69 THEN
                v_filtered_count := v_filtered_count + 1;
                v_filtered_methods(v_filtered_count) := p_method_ids(i);
                v_method_usage_count(v_filtered_count) := 0; -- Initialize usage counter
                DBMS_OUTPUT.PUT_LINE('  Including method ' || p_method_ids(i) || ' (' || v_method_motor_ability || ') in distribution');
            ELSE
                DBMS_OUTPUT.PUT_LINE('  Excluding Koordinacija method ' || p_method_ids(i) || ' from distribution - will be added to other methods');
            END IF;
        END LOOP;
        
        -- If no methods to distribute, return empty
        IF v_filtered_count = 0 THEN
            RETURN v_method_sessions;
        END IF;
        
        -- Distribution logic with max 2 times per method
        WHILE v_current_session <= p_training_frequency LOOP
            v_methods_added_this_round := 0;
            
            -- Try to add each method once in this round (respecting max 2 limit)
            FOR method_idx IN 1..v_filtered_count LOOP
                -- Only add if we haven't reached the session limit and method hasn't been used more than once (round 1) or twice (round 2+)
                IF v_current_session <= p_training_frequency AND 
                   ((v_round = 1 AND v_method_usage_count(method_idx) = 0) OR 
                    (v_round >= 2 AND v_method_usage_count(method_idx) < 2)) THEN
                    
                    -- Add method to current session
                    IF v_method_sessions.EXISTS(v_current_session) THEN
                        v_method_sessions(v_current_session) := v_method_sessions(v_current_session) || ',' || v_filtered_methods(method_idx);
                    ELSE
                        v_method_sessions(v_current_session) := TO_CHAR(v_filtered_methods(method_idx));
                    END IF;
                    
                    -- Update usage counter
                    v_method_usage_count(method_idx) := v_method_usage_count(method_idx) + 1;
                    v_methods_added_this_round := v_methods_added_this_round + 1;
                    
                    DBMS_OUTPUT.PUT_LINE('  Added method ' || v_filtered_methods(method_idx) || ' to session ' || v_current_session || ' (usage: ' || v_method_usage_count(method_idx) || '/2)');
                    
                    -- Move to next session
                    v_current_session := v_current_session + 1;
                END IF;
            END LOOP;
            
            -- If no methods were added this round, we're done
            IF v_methods_added_this_round = 0 THEN
                EXIT;
            END IF;
            
            -- If we've filled all sessions but still have rounds to go, restart session counter for next round
            IF v_current_session > p_training_frequency THEN
                v_round := v_round + 1;
                v_current_session := 1;
                
                -- Stop if we've done 2 rounds (max 2 times per method)
                IF v_round > 2 THEN
                    EXIT;
                END IF;
            END IF;
        END LOOP;
        
        -- Ensure all training sessions have at least one method assigned
        FOR session_num IN 1..p_training_frequency LOOP
            IF NOT v_method_sessions.EXISTS(session_num) THEN
                -- Find a method that has been used less than 2 times
                FOR method_idx IN 1..v_filtered_count LOOP
                    IF v_method_usage_count(method_idx) < 2 THEN
                        v_method_sessions(session_num) := TO_CHAR(v_filtered_methods(method_idx));
                        v_method_usage_count(method_idx) := v_method_usage_count(method_idx) + 1;
                        DBMS_OUTPUT.PUT_LINE('  Filled empty session ' || session_num || ' with method ' || v_filtered_methods(method_idx));
                        EXIT;
                    END IF;
                END LOOP;
                
                -- If still empty, use the first method even if it exceeds 2 times (fallback)
                IF NOT v_method_sessions.EXISTS(session_num) AND v_filtered_count > 0 THEN
                    v_method_sessions(session_num) := TO_CHAR(v_filtered_methods(1));
                    DBMS_OUTPUT.PUT_LINE('  Fallback: Filled empty session ' || session_num || ' with method ' || v_filtered_methods(1));
                END IF;
            END IF;
        END LOOP;
        
        -- Debug output: show final distribution
        DBMS_OUTPUT.PUT_LINE('Final method distribution:');
        FOR i IN 1..p_training_frequency LOOP
            IF v_method_sessions.EXISTS(i) THEN
                DBMS_OUTPUT.PUT_LINE('  Session ' || i || ': Methods ' || v_method_sessions(i));
            END IF;
        END LOOP;
        
        -- Debug output: show method usage counts
        DBMS_OUTPUT.PUT_LINE('Method usage summary:');
        FOR method_idx IN 1..v_filtered_count LOOP
            DBMS_OUTPUT.PUT_LINE('  Method ' || v_filtered_methods(method_idx) || ': used ' || v_method_usage_count(method_idx) || ' times');
        END LOOP;
        
        RETURN v_method_sessions;
    END distribute_methods_by_frequency;

    PROCEDURE create_individual_microcycle(
        p_mesocycle_id IN NUMBER,
        p_microcycle_start_monday IN DATE,
        p_microcycle_num IN NUMBER,
        p_method_ids IN PKG_PERIODIZATION_BUILDER.t_number_array,
        p_training_frequency IN NUMBER,
        p_training_duration IN NUMBER,
        p_easier_exercises_first IN BOOLEAN,
        p_is_active_rest IN BOOLEAN DEFAULT FALSE
    ) IS
        v_microcycle_id NUMBER;
        v_training_days PKG_TRAINING_CALCULATOR.t_day_array;
        v_method_sessions PKG_PERIODIZATION_BUILDER.t_varchar_array;
        v_session_method_ids PKG_PERIODIZATION_BUILDER.t_number_array;
        v_method_exercises PKG_EXERCISE_SELECTOR.t_exercise_array;
        v_stretch_main_exercise NUMBER;
        v_stretch_all_exercise NUMBER;
        v_target_duration NUMBER;
        v_method_target_duration NUMBER;
        v_active_rest_flag NUMBER;
        v_has_gibljivost BOOLEAN;
        v_current_date DATE;
        v_used_motor_abilities_today PKG_EXERCISE_SELECTOR.t_motor_ability_usage;
        v_muscle_group_usage_week PKG_EXERCISE_SELECTOR.t_muscle_group_days;
        v_is_training_day BOOLEAN;
        
        -- Variables for Koordinacija handling
        v_method_motor_ability VARCHAR2(255);
        v_other_method_motor_ability VARCHAR2(255);
        v_koordinacija_exercise_id NUMBER;
        v_session_has_non_koordinacija BOOLEAN;
        
        -- NEW: Track which Koordinacija exercises have been added this week
        TYPE t_koordinacija_tracking IS TABLE OF NUMBER INDEX BY VARCHAR2(50); -- method_id||'_'||day
        v_koordinacija_added_this_week t_koordinacija_tracking;
        v_koordinacija_key VARCHAR2(50);
        
    BEGIN
        v_active_rest_flag := CASE WHEN p_is_active_rest THEN 1 ELSE 0 END;
        v_target_duration := p_training_duration;
        
        -- Check if any methods have Gibljivost exercises
        v_has_gibljivost := PKG_EXERCISE_SELECTOR.has_gibljivost_exercises(p_method_ids);
        
        DBMS_OUTPUT.PUT_LINE('Creating microcycle ' || p_microcycle_num || ' starting ' || TO_CHAR(p_microcycle_start_monday, 'YYYY-MM-DD'));
        
        INSERT INTO microcycles (
            mesocycle_id, first_micro_start_date, microcycle_num, active_rest
        ) VALUES (
            p_mesocycle_id, 
            CAST(p_microcycle_start_monday AS TIMESTAMP WITH TIME ZONE),
            p_microcycle_num,
            v_active_rest_flag
        ) RETURNING id INTO v_microcycle_id;
        
        v_training_days := PKG_TRAINING_CALCULATOR.get_training_days(p_training_frequency);
        v_method_sessions := distribute_methods_by_frequency(p_method_ids, p_training_frequency, p_easier_exercises_first);
        
        v_stretch_main_exercise := PKG_EXERCISE_SELECTOR.get_main_muscle_groups_stretch_exercise();
        v_stretch_all_exercise := PKG_EXERCISE_SELECTOR.get_all_muscle_groups_stretch_exercise();
        
        -- Process ALL training days
        FOR i IN 1..v_training_days.COUNT LOOP
            v_current_date := p_microcycle_start_monday + (v_training_days(i) - 1);
            v_used_motor_abilities_today.DELETE; -- Clear for each day
            
            DBMS_OUTPUT.PUT_LINE('Processing training day ' || v_training_days(i) || ' (' || TO_CHAR(v_current_date, 'YYYY-MM-DD') || ')');
            
            IF v_method_sessions.EXISTS(i) AND v_method_sessions(i) IS NOT NULL THEN
                DBMS_OUTPUT.PUT_LINE('  Using methods: ' || v_method_sessions(i));
                
                -- Parse comma-separated method IDs (these are only non-Koordinacija methods + method_id=69)
                v_session_method_ids := PKG_PERIODIZATION_BUILDER.parse_csv_to_array(v_method_sessions(i));
                
                -- Process each method in this session
                FOR method_idx IN 1..v_session_method_ids.COUNT LOOP
                    -- Divide time equally between methods
                    v_method_target_duration := v_target_duration / v_session_method_ids.COUNT;
                    
                    DBMS_OUTPUT.PUT_LINE('    Processing method ' || v_session_method_ids(method_idx) || ' with duration ' || v_method_target_duration);
                    
                    v_method_exercises := PKG_EXERCISE_SELECTOR.get_exercises_for_method_with_constraints(
                        v_session_method_ids(method_idx), p_easier_exercises_first, v_method_target_duration,
                        v_used_motor_abilities_today, v_muscle_group_usage_week, v_training_days(i)
                    );
                    
                    -- Add method exercises to session
                    FOR j IN 1..v_method_exercises.COUNT LOOP
                        INSERT INTO exercises_microcycles (
                            exercise_id, microcycle_id, day_of_week_number, exercise_date, exercise_finished
                        ) VALUES (
                            v_method_exercises(j), v_microcycle_id, v_training_days(i), v_current_date, 0
                        );
                        
                        DBMS_OUTPUT.PUT_LINE('      Added exercise: ' || v_method_exercises(j));
                    END LOOP;
                END LOOP;
                
                -- MOVED AND CORRECTED: Add Koordinacija exercises ONCE PER SESSION, not once per method
                -- First, check if this session has any non-Koordinacija methods
                v_session_has_non_koordinacija := FALSE;
                FOR method_idx IN 1..v_session_method_ids.COUNT LOOP
                    v_method_motor_ability := PKG_EXERCISE_SELECTOR.get_method_motor_ability(v_session_method_ids(method_idx));
                    IF NOT (UPPER(v_method_motor_ability) LIKE '%KOORDINACIJA%') THEN
                        v_session_has_non_koordinacija := TRUE;
                        EXIT; -- Found one, that's enough
                    END IF;
                END LOOP;
                
                -- Only add Koordinacija exercises if there are non-Koordinacija methods in this session
                IF v_session_has_non_koordinacija THEN
                    DBMS_OUTPUT.PUT_LINE('      Session has non-Koordinacija methods, checking for Koordinacija exercises to add...');
                    
                    -- Check ALL methods in p_method_ids for Koordinacija (not just session methods)
                    FOR k IN 1..p_method_ids.COUNT LOOP
                        v_other_method_motor_ability := PKG_EXERCISE_SELECTOR.get_method_motor_ability(p_method_ids(k));
                        
                        -- If we find a Koordinacija method (but NOT method_id=69), add one exercise to this session
                        IF UPPER(v_other_method_motor_ability) LIKE '%KOORDINACIJA%' AND p_method_ids(k) != 69 THEN
                            -- NEW: Create unique key for this combination (method + day)
                            v_koordinacija_key := p_method_ids(k) || '_' || v_training_days(i);
                            
                            -- NEW: Only add if we haven't already added this combination this week
                            IF NOT v_koordinacija_added_this_week.EXISTS(v_koordinacija_key) THEN
                                DBMS_OUTPUT.PUT_LINE('      Found Koordinacija method ' || p_method_ids(k) || ', adding exercise to session...');
                                
                                v_koordinacija_exercise_id := PKG_EXERCISE_SELECTOR.get_koordinacija_exercise_for_method(
                                    p_method_ids(k), v_session_method_ids(1), p_easier_exercises_first -- Use first method as reference
                                );
                                
                                IF v_koordinacija_exercise_id IS NOT NULL THEN
                                    INSERT INTO exercises_microcycles (
                                        exercise_id, microcycle_id, day_of_week_number, exercise_date, exercise_finished
                                    ) VALUES (
                                        v_koordinacija_exercise_id, v_microcycle_id, v_training_days(i), v_current_date, 0
                                    );
                                    
                                    -- NEW: Mark this combination as added
                                    v_koordinacija_added_this_week(v_koordinacija_key) := 1;
                                    
                                    DBMS_OUTPUT.PUT_LINE('      *** ADDED KOORDINACIJA EXERCISE ' || v_koordinacija_exercise_id || ' to session (key: ' || v_koordinacija_key || ') ***');
                                END IF;
                            ELSE
                                DBMS_OUTPUT.PUT_LINE('      Koordinacija exercise from method ' || p_method_ids(k) || ' already added on day ' || v_training_days(i) || ' this week - skipping');
                            END IF;
                        END IF;
                    END LOOP;
                END IF;
                
                -- Add stretching LAST if no Gibljivost exercises and training is on Mon/Wed/Fri
                IF NOT v_has_gibljivost AND v_stretch_main_exercise IS NOT NULL AND 
                v_training_days(i) IN (1, 3, 5) THEN
                    INSERT INTO exercises_microcycles (
                        exercise_id, microcycle_id, day_of_week_number, exercise_date, exercise_finished
                    ) VALUES (
                        v_stretch_main_exercise, v_microcycle_id, v_training_days(i), v_current_date, 0
                    );
                    
                    DBMS_OUTPUT.PUT_LINE('    Added main stretching: ' || v_stretch_main_exercise);
                END IF;
            END IF;
        END LOOP;
        
        -- Always add Monday/Wednesday/Friday stretching when no training session on those days
        IF NOT v_has_gibljivost AND v_stretch_main_exercise IS NOT NULL THEN
            FOR day_num IN 1..7 LOOP
                IF day_num IN (1, 3, 5) THEN -- Monday, Wednesday, Friday
                    -- Check if this day is a training day
                    v_is_training_day := FALSE;
                    FOR i IN 1..v_training_days.COUNT LOOP
                        IF v_training_days(i) = day_num THEN
                            v_is_training_day := TRUE;
                            EXIT;
                        END IF;
                    END LOOP;
                    
                    -- Add stretching if no training session on this day
                    IF NOT v_is_training_day THEN
                        v_current_date := p_microcycle_start_monday + (day_num - 1);
                        
                        INSERT INTO exercises_microcycles (
                            exercise_id, microcycle_id, day_of_week_number, exercise_date, exercise_finished
                        ) VALUES (
                            v_stretch_main_exercise, v_microcycle_id, day_num, v_current_date, 0
                        );
                        
                        DBMS_OUTPUT.PUT_LINE('    Added Mon/Wed/Fri stretching (no training): Day ' || day_num || ', Exercise: ' || v_stretch_main_exercise);
                    END IF;
                END IF;
            END LOOP;
        END IF;
        
        -- Add Sunday stretching if no Gibljivost
        IF NOT v_has_gibljivost AND v_stretch_all_exercise IS NOT NULL THEN
            v_current_date := p_microcycle_start_monday + 6; -- Sunday
            INSERT INTO exercises_microcycles (
                exercise_id, microcycle_id, day_of_week_number, exercise_date, exercise_finished
            ) VALUES (
                v_stretch_all_exercise, v_microcycle_id, 7, v_current_date, 0
            );
            
            DBMS_OUTPUT.PUT_LINE('    Added Sunday stretching: ' || v_stretch_all_exercise);
        END IF;
        
    END create_individual_microcycle;


END PKG_MESOCYCLE_MANAGER;
/









---User managment
CREATE OR REPLACE PACKAGE PKG_USER_MANAGEMENT AS
    
    -- Register procedure - creates new user
    PROCEDURE register_user(
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone_number IN VARCHAR2,
        p_email IN VARCHAR2,
        p_password IN VARCHAR2,
        p_role IN NUMBER,
        p_user_id OUT NUMBER
    );
    
    -- Update user - Version 1: Update all fields
    PROCEDURE update_user(
        p_user_id IN NUMBER,
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone_number IN VARCHAR2,
        p_email IN VARCHAR2,
        p_password IN VARCHAR2,
        p_role IN NUMBER
    );
    
    -- Update user - Version 2: Update basic info only (no password/role)
    PROCEDURE update_user(
        p_user_id IN NUMBER,
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone_number IN VARCHAR2,
        p_email IN VARCHAR2
    );
    
    -- Update user - Version 3: Update password only
    PROCEDURE update_user(
        p_user_id IN NUMBER,
        p_password IN VARCHAR2
    );
    
    -- Helper function to check if email exists
    FUNCTION email_exists(p_email IN VARCHAR2) RETURN BOOLEAN;
    
    -- Helper function to get user details
    FUNCTION get_user_details(p_user_id IN NUMBER) RETURN SYS_REFCURSOR;
    
    -- Helper function to validate user exists
    FUNCTION user_exists(p_user_id IN NUMBER) RETURN BOOLEAN;
    
END PKG_USER_MANAGEMENT;
/

CREATE OR REPLACE PACKAGE BODY PKG_USER_MANAGEMENT AS

    PROCEDURE register_user(
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone_number IN VARCHAR2,
        p_email IN VARCHAR2,
        p_password IN VARCHAR2,
        p_role IN NUMBER,
        p_user_id OUT NUMBER
    ) IS
    BEGIN
        -- Validate required fields
        IF p_first_name IS NULL OR p_last_name IS NULL OR 
           p_phone_number IS NULL OR p_email IS NULL OR 
           p_password IS NULL OR p_role IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'All fields are required for registration');
        END IF;
        
        -- Check if email already exists
        IF email_exists(p_email) THEN
            RAISE_APPLICATION_ERROR(-20002, 'User with this email already exists');
        END IF;
        
        -- Validate role (assuming 1=athlete, 2=trainer, etc.)
        IF p_role NOT IN (1, 2) THEN
            RAISE_APPLICATION_ERROR(-20003, 'Invalid role. Use 1 for athlete, 2 for trainer');
        END IF;
        
        -- Insert new user
        INSERT INTO users (
            first_name, last_name, phone_number, email, password, role
        ) VALUES (
            TRIM(p_first_name), TRIM(p_last_name), TRIM(p_phone_number), 
            LOWER(TRIM(p_email)), p_password, p_role
        ) RETURNING id INTO p_user_id;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('User registered successfully with ID: ' || p_user_id);
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            ROLLBACK;
            RAISE_APPLICATION_ERROR(-20002, 'User with this email already exists');
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Registration error: ' || SQLERRM);
            RAISE;
    END register_user;

    -- Update user - Version 1: Update all fields
    PROCEDURE update_user(
        p_user_id IN NUMBER,
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone_number IN VARCHAR2,
        p_email IN VARCHAR2,
        p_password IN VARCHAR2,
        p_role IN NUMBER
    ) IS
        v_current_email VARCHAR2(255);
        v_rows_updated NUMBER;
    BEGIN
        -- Validate user exists
        IF NOT user_exists(p_user_id) THEN
            RAISE_APPLICATION_ERROR(-20004, 'User with ID ' || p_user_id || ' does not exist');
        END IF;
        
        -- Get current email to check if it's changing
        SELECT email INTO v_current_email 
        FROM users 
        WHERE id = p_user_id;
        
        -- If email is changing, check if new email already exists
        IF LOWER(TRIM(p_email)) != LOWER(v_current_email) THEN
            IF email_exists(p_email) THEN
                RAISE_APPLICATION_ERROR(-20002, 'Email already exists for another user');
            END IF;
        END IF;
        
        -- Validate role
        IF p_role NOT IN (1, 2) THEN
            RAISE_APPLICATION_ERROR(-20003, 'Invalid role. Use 1 for athlete, 2 for trainer');
        END IF;
        
        -- Update user
        UPDATE users 
        SET first_name = TRIM(p_first_name),
            last_name = TRIM(p_last_name),
            phone_number = TRIM(p_phone_number),
            email = LOWER(TRIM(p_email)),
            password = p_password,
            role = p_role
        WHERE id = p_user_id;
        
        v_rows_updated := SQL%ROWCOUNT;
        
        IF v_rows_updated = 0 THEN
            RAISE_APPLICATION_ERROR(-20004, 'No user found with ID: ' || p_user_id);
        END IF;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('User ' || p_user_id || ' updated successfully (all fields)');
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Update error (all fields): ' || SQLERRM);
            RAISE;
    END update_user;

    -- Update user - Version 2: Update basic info only (no password/role)
    PROCEDURE update_user(
        p_user_id IN NUMBER,
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone_number IN VARCHAR2,
        p_email IN VARCHAR2
    ) IS
        v_current_email VARCHAR2(255);
        v_rows_updated NUMBER;
    BEGIN
        -- Validate user exists
        IF NOT user_exists(p_user_id) THEN
            RAISE_APPLICATION_ERROR(-20004, 'User with ID ' || p_user_id || ' does not exist');
        END IF;
        
        -- Get current email to check if it's changing
        SELECT email INTO v_current_email 
        FROM users 
        WHERE id = p_user_id;
        
        -- If email is changing, check if new email already exists
        IF LOWER(TRIM(p_email)) != LOWER(v_current_email) THEN
            IF email_exists(p_email) THEN
                RAISE_APPLICATION_ERROR(-20002, 'Email already exists for another user');
            END IF;
        END IF;
        
        -- Update user basic info
        UPDATE users 
        SET first_name = TRIM(p_first_name),
            last_name = TRIM(p_last_name),
            phone_number = TRIM(p_phone_number),
            email = LOWER(TRIM(p_email))
        WHERE id = p_user_id;
        
        v_rows_updated := SQL%ROWCOUNT;
        
        IF v_rows_updated = 0 THEN
            RAISE_APPLICATION_ERROR(-20004, 'No user found with ID: ' || p_user_id);
        END IF;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('User ' || p_user_id || ' updated successfully (basic info)');
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Update error (basic info): ' || SQLERRM);
            RAISE;
    END update_user;

    -- Update user - Version 3: Update password only
    PROCEDURE update_user(
        p_user_id IN NUMBER,
        p_password IN VARCHAR2
    ) IS
        v_rows_updated NUMBER;
    BEGIN
        -- Validate user exists
        IF NOT user_exists(p_user_id) THEN
            RAISE_APPLICATION_ERROR(-20004, 'User with ID ' || p_user_id || ' does not exist');
        END IF;
        
        -- Validate password
        IF p_password IS NULL OR LENGTH(TRIM(p_password)) < 6 THEN
            RAISE_APPLICATION_ERROR(-20005, 'Password must be at least 6 characters long');
        END IF;
        
        -- Update password
        UPDATE users 
        SET password = p_password
        WHERE id = p_user_id;
        
        v_rows_updated := SQL%ROWCOUNT;
        
        IF v_rows_updated = 0 THEN
            RAISE_APPLICATION_ERROR(-20004, 'No user found with ID: ' || p_user_id);
        END IF;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Password updated successfully for user ' || p_user_id);
        
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Password update error: ' || SQLERRM);
            RAISE;
    END update_user;

    FUNCTION email_exists(p_email IN VARCHAR2) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM users
        WHERE LOWER(email) = LOWER(TRIM(p_email));
        
        RETURN (v_count > 0);
        
    EXCEPTION
        WHEN OTHERS THEN
            RETURN FALSE;
    END email_exists;

    FUNCTION get_user_details(p_user_id IN NUMBER) RETURN SYS_REFCURSOR IS
        v_cursor SYS_REFCURSOR;
    BEGIN
        OPEN v_cursor FOR
            SELECT id, first_name, last_name, phone_number, email, role
            FROM users
            WHERE id = p_user_id;
            
        RETURN v_cursor;
        
    EXCEPTION
        WHEN OTHERS THEN
            IF v_cursor%ISOPEN THEN
                CLOSE v_cursor;
            END IF;
            RETURN NULL;
    END get_user_details;

    FUNCTION user_exists(p_user_id IN NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM users
        WHERE id = p_user_id;
        
        RETURN (v_count > 0);
        
    EXCEPTION
        WHEN OTHERS THEN
            RETURN FALSE;
    END user_exists;

END PKG_USER_MANAGEMENT;
/











--create view for READ on CRUD
CREATE OR REPLACE PACKAGE PKG_INFORMATION_VIEW AS
    
    -- Type definition for periodization record (now includes end_date)
    TYPE t_periodization_record IS RECORD (
        periodization_id NUMBER,
        periodization_name VARCHAR2(255),
        athlete_name VARCHAR2(511),
        date_created VARCHAR2(19), -- Format: YYYY-MM-DD HH24:MI:SS
        end_date VARCHAR2(19)      -- Format: YYYY-MM-DD HH24:MI:SS
    );
    
    -- Type definition for array of periodization records
    TYPE t_periodization_array IS TABLE OF t_periodization_record;
    
    -- Main function to get all periodizations for a trainer (returns array)
    FUNCTION get_all_periodizations(p_trainer_id IN NUMBER) RETURN t_periodization_array PIPELINED;
    
    -- Function to get periodizations as simple cursor (alternative for direct SQL calls)
    FUNCTION get_periodizations_cursor(p_trainer_id IN NUMBER) RETURN SYS_REFCURSOR;
    
    -- Function to get single periodization details
    FUNCTION get_periodization_details(p_periodization_id IN NUMBER) RETURN t_periodization_record;
    
    -- Function to validate trainer exists
    FUNCTION trainer_exists(p_trainer_id IN NUMBER) RETURN BOOLEAN;
    
END PKG_INFORMATION_VIEW;
/

CREATE OR REPLACE PACKAGE BODY PKG_INFORMATION_VIEW AS

    FUNCTION get_all_periodizations(p_trainer_id IN NUMBER) RETURN t_periodization_array PIPELINED IS
        v_record t_periodization_record;
        
        CURSOR c_periodizations IS
            SELECT 
                p.id as periodization_id,
                p.periodization_name,
                u_athlete.first_name || ' ' || u_athlete.last_name as athlete_name,
                TO_CHAR(p.date_from, 'YYYY-MM-DD HH24:MI:SS') as date_created,
                TO_CHAR(p.date_to, 'YYYY-MM-DD HH24:MI:SS') as end_date
            FROM periodizations p
            JOIN users u_athlete ON p.athlete_id = u_athlete.id
            WHERE p.trainer_id = p_trainer_id
            ORDER BY p.date_from DESC, p.id DESC;
            
    BEGIN
        -- Validate trainer exists
        IF NOT trainer_exists(p_trainer_id) THEN
            RAISE_APPLICATION_ERROR(-20001, 'Trainer with ID ' || p_trainer_id || ' not found');
        END IF;
        
        -- Process each periodization and pipe the results
        FOR rec IN c_periodizations LOOP
            v_record.periodization_id := rec.periodization_id;
            v_record.periodization_name := rec.periodization_name;
            v_record.athlete_name := rec.athlete_name;
            v_record.date_created := rec.date_created;
            v_record.end_date := rec.end_date;
            
            PIPE ROW(v_record);
        END LOOP;
        
        RETURN;
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error in get_all_periodizations: ' || SQLERRM);
            RAISE;
    END get_all_periodizations;

    FUNCTION get_periodizations_cursor(p_trainer_id IN NUMBER) RETURN SYS_REFCURSOR IS
        v_cursor SYS_REFCURSOR;
    BEGIN
        -- Validate trainer exists
        IF NOT trainer_exists(p_trainer_id) THEN
            RAISE_APPLICATION_ERROR(-20001, 'Trainer with ID ' || p_trainer_id || ' not found');
        END IF;
        
        OPEN v_cursor FOR
            SELECT 
                p.id as periodization_id,
                p.periodization_name,
                u_athlete.first_name || ' ' || u_athlete.last_name as athlete_name,
                TO_CHAR(p.date_from, 'YYYY-MM-DD HH24:MI:SS') as date_created,
                TO_CHAR(p.date_to, 'YYYY-MM-DD HH24:MI:SS') as end_date
            FROM periodizations p
            JOIN users u_athlete ON p.athlete_id = u_athlete.id
            WHERE p.trainer_id = p_trainer_id
            ORDER BY p.date_from DESC, p.id DESC;
            
        RETURN v_cursor;
        
    EXCEPTION
        WHEN OTHERS THEN
            IF v_cursor%ISOPEN THEN
                CLOSE v_cursor;
            END IF;
            DBMS_OUTPUT.PUT_LINE('Error in get_periodizations_cursor: ' || SQLERRM);
            RAISE;
    END get_periodizations_cursor;

    FUNCTION get_periodization_details(p_periodization_id IN NUMBER) RETURN t_periodization_record IS
        v_record t_periodization_record;
    BEGIN
        SELECT 
            p.id,
            p.periodization_name,
            u_athlete.first_name || ' ' || u_athlete.last_name as athlete_name,
            TO_CHAR(p.date_from, 'YYYY-MM-DD HH24:MI:SS') as date_created,
            TO_CHAR(p.date_to, 'YYYY-MM-DD HH24:MI:SS') as end_date
        INTO v_record.periodization_id, v_record.periodization_name, 
             v_record.athlete_name, v_record.date_created, v_record.end_date
        FROM periodizations p
        JOIN users u_athlete ON p.athlete_id = u_athlete.id
        WHERE p.id = p_periodization_id;
        
        RETURN v_record;
        
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002, 'Periodization with ID ' || p_periodization_id || ' not found');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error in get_periodization_details: ' || SQLERRM);
            RAISE;
    END get_periodization_details;

    FUNCTION trainer_exists(p_trainer_id IN NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM users
        WHERE id = p_trainer_id AND role = 2; -- 2 = trainer
        
        RETURN (v_count > 0);
        
    EXCEPTION
        WHEN OTHERS THEN
            RETURN FALSE;
    END trainer_exists;

END PKG_INFORMATION_VIEW;
/










SELECT m.microcycle_num, m.active_rest, em.day_of_week_number, e.exercise, e.description
FROM periodizations p
INNER JOIN mesocycles mes ON mes.periodization_id=p.id
INNER JOIN microcycles m ON mes.id=m.mesocycle_id
INNER JOIN exercises_microcycles em ON m.id=em.microcycle_id
INNER JOIN exercises e ON em.exercise_id=e.id
WHERE p.periodization_name='neki'
ORDER BY m.microcycle_num ASC, em.day_of_week_number ASC, e.id ASC;


TRUNCATE TABLE exercises_microcycles;
TRUNCATE TABLE microcycles;
TRUNCATE TABLE mesocycles;
TRUNCATE TABLE competitions;
TRUNCATE TABLE periodizations;


-- Test the complete system
SET SERVEROUTPUT ON

BEGIN
    PKG_PERIODIZATION_BUILDER.create_periodization(
        p_athlete_id => 25,
        p_trainer_id => 24,
        p_difficulty => 6, -- 4x per week, easier exercises first
        p_competition_date => DATE '2025-08-15', -- Competition date
        p_mesocycle_lengths => '4,4,4', -- 14 total weeks
        p_method_ids => '49,71,70|52,71,66|55,74,65', -- 3 methods per mesocycle
        p_periodization_name => 'neki'
    );
END;
/

-- Verify the results
SELECT 
    m.id as mesocycle_id,
    mc.microcycle_num,
    mc.active_rest,
    TO_CHAR(mc.first_micro_start_date, 'YYYY-MM-DD Day') as start_date
FROM mesocycles m
JOIN microcycles mc ON m.id = mc.mesocycle_id
ORDER BY mc.microcycle_num;


SELECT 
    method_group,
    LISTAGG(method_name, ', ') WITHIN GROUP (ORDER BY method_name) AS methods
FROM methods
GROUP BY method_group
ORDER BY method_group;
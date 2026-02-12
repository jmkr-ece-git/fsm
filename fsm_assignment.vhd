LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY fsm_assignment IS
  PORT (
    clk : IN STD_LOGIC;
    reset : IN STD_LOGIC;
    in1 : IN STD_LOGIC;
    in2 : IN STD_LOGIC;
    out1 : OUT STD_LOGIC;
    out2 : OUT STD_LOGIC
  );
END fsm_assignment;

ARCHITECTURE three_process OF fsm_assignment IS

  TYPE state_type IS (Init, A, B);
  SIGNAL current_state, next_state : state_type;

  -- Output signals (internal)
  SIGNAL out1_reg, out2_reg : STD_LOGIC;

BEGIN

  -- 1 State Register Process
  PROCESS (clk, reset)
  BEGIN
    IF reset = '0' THEN
      current_state <= Init;
    ELSIF rising_edge(clk) THEN
      current_state <= next_state;
    END IF;
  END PROCESS;

  -- 2 Next State Logic Process
  PROCESS (current_state, in1, in2)
  BEGIN
    CASE current_state IS
      WHEN Init =>
        IF in1 = '0' THEN
          next_state <= A;
        ELSE
          next_state <= B;
        END IF;

      WHEN A =>
        IF in2 = '0' THEN
          next_state <= A;
        ELSE
          next_state <= B;
        END IF;

      WHEN B =>
        IF in1 = '0' THEN
          next_state <= B;
        ELSE
          next_state <= A;
        END IF;
    END CASE;
  END PROCESS;

  -- 3 Output Logic Process
  PROCESS (current_state, in1, in2)
  BEGIN
    -- Default outputs
    out1_reg <= '0';
    out2_reg <= '0';

    CASE current_state IS
      WHEN Init =>
        out1_reg <= '0';
        IF in1 = '1' THEN
          out2_reg <= '1';
        ELSE
          out2_reg <= '0';
        END IF;

      WHEN A =>
        out1_reg <= '1';
        IF in2 = '0' THEN
          out2_reg <= '1';
        ELSE
          out2_reg <= '0';
        END IF;

      WHEN B =>
        out1_reg <= '0';
        IF in1 = '0' THEN
          out2_reg <= '0';
        ELSE
          out2_reg <= '1';
        END IF;
    END CASE;
  END PROCESS;

  -- Assign outputs
  out1 <= out1_reg;
  out2 <= out2_reg;

END ARCHITECTURE;
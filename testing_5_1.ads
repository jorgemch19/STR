-- Especificacion de Modos de Funcionamiento (prototipo 5)
--
-- El modo lo cambia la interrupcion del boton (button_interrupt.ads):
--    0   - 3   s : AUTOMATICO
--    3   - 6,5 s : MANUAL
--    6,5 - 11,5 s: AUTOMATICO
--    11,5 - 20 s : MANUAL

with Ada.Real_Time; use Ada.Real_Time;
with devicesfss_v1; use devicesfss_v1;

package testing_5_1 is
   ---------------------------------------------------------------------
   ------ Access time for devices
   ---------------------------------------------------------------------
   WCET_Distance: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
   WCET_Light: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);

   WCET_Joystick: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
   WCET_PilotPresence: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);
   WCET_PilotButton: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);

   WCET_Power: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(4);

   WCET_Speed: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(7);
   WCET_Altitude: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(18);

   WCET_Pitch: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(20);
   WCET_Roll: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(18);

   WCET_Display: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(15);
   WCET_Alarm: constant Ada.Real_Time.Time_Span := Ada.Real_Time.Milliseconds(5);

   ---------------------------------------------------------------------
   ------ SCENARIO -----------------------------------------------------
   ---------------------------------------------------------------------
   -- Initial_Altitude: Altitude_Samples_Type := 8000;

   ---------------------------------------------------------------------
   ------ DISTANCE: un obstaculo en modo manual y otro en automatico
   cantidad_datos_Distancia: constant := 200;
   type Indice_Secuencia_Distancia is mod cantidad_datos_Distancia;
   type tipo_Secuencia_Distancia is array (Indice_Secuencia_Distancia) of Distance_Samples_Type;

   Distance_Simulation: tipo_Secuencia_Distancia :=
      (
      0 .. 44 => 5555, -- 0-4,5 s: sin obstaculo
      45 .. 54 => 1100, -- 4,5-5,5 s (manual): alarma sin maniobra
      55 .. 94 => 5555, -- 5,5-9,5 s: sin obstaculo
      95 .. 99 => 1100, -- 9,5-10 s (auto): alarma y maniobra
      100 .. 199 => 5555); -- 10-20 s: sin obstaculo

   ---------------------------------------------------------------------
   ------ LIGHT: buena visibilidad en todo el escenario
   cantidad_datos_Light: constant := 200;
   type Indice_Secuencia_Light is mod cantidad_datos_Light;
   type tipo_Secuencia_Light is array (Indice_Secuencia_Light) of Light_Samples_Type;

   Light_Intensity_Simulation: tipo_Secuencia_Light := (others => 700);

   ---------------------------------------------------------------------
   ------ JOYSTICK: el mismo tipo de orden en automatico y en manual
   cantidad_datos_Joystick: constant := 200;
   type Indice_Secuencia_Joystick is mod cantidad_datos_Joystick;
   type tipo_Secuencia_Joystick is array (Indice_Secuencia_Joystick) of Joystick_Samples_Type;

   Joystick_Simulation: tipo_Secuencia_Joystick :=
      (
      0 .. 9 => (x => 0, y => 0), -- 0-1 s: centrado
      10 .. 24 => (x => 10, y => 0), -- 1-2,5 s (auto): sube
      25 .. 31 => (x => 0, y => 0), -- 2,5-3,2 s: centrado
      32 .. 44 => (x => 10, y => 40), -- 3,2-4,5 s (manual): no se aplica, pero hay alerta de alabeo
      45 .. 199 => (x => 0, y => 0)); -- 4,5-20 s: centrado

   ---------------------------------------------------------------------
   ------ POWER: 750 (900 km/h), 500 (600 km/h) entre 5,5 y 7,5 s
   cantidad_datos_Power: constant := 200;
   type Indice_Secuencia_Power is mod cantidad_datos_Power;
   type tipo_Secuencia_Power is array (Indice_Secuencia_Power) of Power_Samples_Type;

   Power_Simulation: tipo_Secuencia_Power :=
      (
      0 .. 54 => 750,
      55 .. 74 => 500, -- 5,5-7,5 s: en manual no se aplica, en automatico si
      75 .. 199 => 750);

   ---------------------------------------------------------------------
   ------ PILOT'S PRESENCE 1
   cantidad_datos_PilotPresence: constant := 200;
   type Indice_Secuencia_PilotPresence is mod cantidad_datos_PilotPresence;
   type tipo_Secuencia_PilotPresence is array (Indice_Secuencia_PilotPresence) of PilotPresence_Samples_Type;

   PilotPresence_Simulation: tipo_Secuencia_PilotPresence := (others => 1);

   ---------------------------------------------------------------------
   ------ PILOT'S BUTTON 0 (el modo lo cambia la interrupcion)
   cantidad_datos_PilotButton: constant := 200;
   type Indice_Secuencia_PilotButton is mod cantidad_datos_PilotButton;
   type tipo_Secuencia_PilotButton is array (Indice_Secuencia_PilotButton) of PilotButton_Samples_Type;

   PilotButton_Simulation: tipo_Secuencia_PilotButton := (others => 0);

end testing_5_1;

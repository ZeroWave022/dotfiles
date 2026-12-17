{ ... }:

{
  flake.modules.homeManager.desktop = {
    programs.plasma.desktop.widgets = [
      {
        config = {
          UserBackgroundHints = "ShadowBackground";
          ConfigDialog = {
            DialogHeight = 630;
            DialogWidth = 810;
          };
          Units = {
            pressureUnit = 5008;
            speedUnit = 9001;
            temperatureUnit = 6001;
            visibilityUnit = 2007;
          };
          WeatherStation = {
            placeDisplayName = "Trondheim, Norway, NO";
            placeInfo = "Trondheim, Norway, NO|3133880";
            provider = "bbcukmet";
          };
        };
        name = "org.kde.plasma.weather";

        position = {
          horizontal = 32;
          vertical = 32;
        };

        size = {
          width = 640;
          height = 416;
        };
      }

      {
        digitalClock = {
          position = {
            horizontal = 672;
            vertical = 80;
          };

          size = {
            width = 1232;
            height = 80;
          };
        };
      }

      {
        config = {
          Agenda = {
            showWeekNumbers = true;
          };
          ConfigDialog = {
            DialogHeight = 630;
            DialogWidth = 810;
          };
        };

        name = "org.kde.plasma.calendar";

        position = {
          horizontal = 1904;
          vertical = 16;
        };

        size = {
          width = 640;
          height = 448;
        };
      }

      {
        systemMonitor = {
          position = {
            horizontal = 1904;
            vertical = 480;
          };

          size = {
            width = 640;
            height = 464;
          };

          title = "Individual Core Usage";
          displayStyle = "org.kde.ksysguard.barchart";

          sensors = [
            {
              name = "cpu/cpu0/usage";
              color = "61,174,233";
              label = "Core 1";
            }
            {
              name = "cpu/cpu1/usage";
              color = "61,142,233";
              label = "Core 2";
            }
            {
              name = "cpu/cpu2/usage";
              color = "61,110,233";
              label = "Core 3";
            }
            {
              name = "cpu/cpu3/usage";
              color = "61,77,233";
              label = "Core 4";
            }
            {
              name = "cpu/cpu4/usage";
              color = "77,61,233";
              label = "Core 5";
            }
            {
              name = "cpu/cpu5/usage";
              color = "109,61,233";
              label = "Core 6";
            }
            {
              name = "cpu/cpu6/usage";
              color = "141,61,233";
              label = "Core 7";
            }
            {
              name = "cpu/cpu7/usage";
              color = "174,61,233";
              label = "Core 8";
            }
            {
              name = "cpu/cpu8/usage";
              color = "206,61,233";
              label = "Core 9";
            }
            {
              name = "cpu/cpu9/usage";
              color = "233,61,228";
              label = "Core 10";
            }
            {
              name = "cpu/cpu10/usage";
              color = "233,61,196";
              label = "Core 11";
            }
            {
              name = "cpu/cpu11/usage";
              color = "233,61,163";
              label = "Core 12";
            }
            {
              name = "cpu/cpu12/usage";
              color = "233,61,131";
              label = "Core 13";
            }
            {
              name = "cpu/cpu13/usage";
              color = "233,61,99";
              label = "Core 14";
            }
            {
              name = "cpu/cpu14/usage";
              color = "233,61,67";
              label = "Core 15";
            }
            {
              name = "cpu/cpu15/usage";
              color = "233,88,61";
              label = "Core 16";
            }
            {
              name = "cpu/cpu16/usage";
              color = "233,120,61";
              label = "Core 17";
            }
            {
              name = "cpu/cpu17/usage";
              color = "233,152,61";
              label = "Core 18";
            }
            {
              name = "cpu/cpu18/usage";
              color = "233,184,61";
              label = "Core 19";
            }
            {
              name = "cpu/cpu19/usage";
              color = "233,217,61";
              label = "Core 20";
            }
            {
              name = "cpu/cpu20/usage";
              color = "217,233,61";
              label = "Core 21";
            }
            {
              name = "cpu/cpu21/usage";
              color = "185,233,61";
              label = "Core 22";
            }
            {
              name = "cpu/cpu22/usage";
              color = "153,233,61";
              label = "Core 23";
            }
            {
              name = "cpu/cpu23/usage";
              color = "120,233,61";
              label = "Core 24";
            }
            {
              name = "cpu/cpu24/usage";
              color = "88,233,61";
              label = "Core 25";
            }
            {
              name = "cpu/cpu25/usage";
              color = "61,233,66";
              label = "Core 26";
            }
            {
              name = "cpu/cpu26/usage";
              color = "61,233,98";
              label = "Core 27";
            }
            {
              name = "cpu/cpu27/usage";
              color = "61,233,131";
              label = "Core 28";
            }
            {
              name = "cpu/cpu28/usage";
              color = "61,233,163";
              label = "Core 29";
            }
            {
              name = "cpu/cpu29/usage";
              color = "61,233,195";
              label = "Core 30";
            }
            {
              name = "cpu/cpu30/usage";
              color = "61,233,227";
              label = "Core 31";
            }
            {
              name = "cpu/cpu31/usage";
              color = "61,206,233";
              label = "Core 32";
            }
          ];

          totalSensors = [ "cpu/all/usage" ];
        };
      }

      {
        systemMonitor = {
          position = {
            horizontal = 2304;
            vertical = 960;
          };

          size = {
            width = 224;
            height = 400;
          };

          title = "Network Speed";
          displayStyle = "org.kde.ksysguard.linechart";

          sensors = [
            {
              name = "network/all/download";
              color = "61,174,233";
              label = "Download";
            }
            {
              name = "network/all/upload";
              color = "233,120,61";
              label = "Upload";
            }
          ];
        };
      }
    ];
  };
}

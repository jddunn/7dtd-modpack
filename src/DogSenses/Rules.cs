// Pure rules of zzzz_DogSenses: no game or Unity types, so they can be tested outside the game
// (rules-test.ps1 compiles this file alone with Add-Type).
using System;

namespace DogSenses
{
    public static class Rules
    {
        public const int PhaseNone = 0;
        public const int PhaseNightBefore = 1;   // from two hours before dusk the day before, until dawn of the blood-moon day
        public const int PhaseBloodMoonDay = 2;  // dawn to dusk of the blood-moon day (the horde starts at dusk)

        // day/hour from GameUtils.WorldTimeToDays/Hours, bmDay = GameStats BloodMoonDay, dusk/dawn = World.DuskHour/DawnHour.
        // The blood moon itself (day bmDay from dusk to dawn of bmDay+1) is World.isEventBloodMoon and handled by the caller.
        public static int BloodMoonPhase(int day, int hour, int bmDay, int dusk, int dawn)
        {
            if (bmDay <= 1) return PhaseNone;
            if ((day == bmDay - 1 && hour >= dusk - 2) || (day == bmDay && hour < dawn)) return PhaseNightBefore;
            if (day == bmDay && hour >= dawn && hour < dusk) return PhaseBloodMoonDay;
            return PhaseNone;
        }

        // The one howl (off by default): the hour before dusk and the dusk hour itself, the evening before the blood moon.
        public static bool HowlWindow(int day, int hour, int bmDay, int dusk)
        {
            return bmDay > 1 && day == bmDay - 1 && hour >= dusk - 1 && hour <= dusk;
        }

        // How worth-telling a hidden hostile is. The dog growls when the best score reaches Settings.MinScore (0.5).
        public static float Score(bool human, float dOwner, float minDist, float range, bool hunting, bool approaching, bool sleeper)
        {
            float s = human ? 1.3f : 1f;
            float p = 1f - (dOwner - minDist) / Math.Max(1f, range);
            if (p < 0.2f) p = 0.2f;
            if (p > 1f) p = 1f;
            s *= p;
            if (hunting) s *= 1.5f;
            else if (approaching) s *= 1.2f;
            else if (sleeper) s *= 0.7f;
            return s;
        }

        public static float GrowlCooldown(int growlsInWindow, int burstCount, float baseCooldown, float jitter, float burstCooldown)
        {
            return growlsInWindow >= burstCount ? burstCooldown : baseCooldown + jitter;
        }

        // Budget period: every day and every night is its own period. A night that started before midnight keeps its key after it.
        public static int Period(int day, int hour, bool dark, int dawn)
        {
            if (dark && hour < dawn) day -= 1;
            return day * 2 + (dark ? 1 : 0);
        }

        // Game minutes -> world-time units (1000 per game hour).
        public static ulong GameMinutes(int minutes) { return (ulong)(minutes * 1000 / 60); }
    }
}

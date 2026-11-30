// zzzz_DogSenses 1.0.0 - the adopted K9 dog gives INFORMATION, never firepower.
//   * growls and turns toward a hostile its owner cannot see yet (behind, behind a wall, in the dark)
//   * whines a few times when badly hurt, whimpers while downed
//   * gets restless the evening before and the day of a blood moon
// C# 5 (csc v4.0.30319). Server/host-side only: clients just hear the sounds (Entity.PlayOneShot ->
// Audio.Manager.BroadcastPlay -> NetPackageAudio) and see the turn (entity rotation sync).
// No Harmony, no new net packages, no HUD/map output, nothing saved. Without K9Companion it does nothing (one log line).
// Every failure is caught; 5 failures within 10 minutes switch the feature off for the current game (it is re-armed at
// the next GameStartDone).
// Design choices: no DistantFade cut-offs (sounds.xml), no pitch below 0.85, one growl for every
// kind of hostile, the dog's own body no longer blocks its line of sight, hurt whines capped per episode, idle wolf calls
// held off around cues, notice chance below 100%, night range = day range, a growl budget per day and per night, stricter
// at your base, foxes and storm hallucinations ignored, Night Moments threats always noticed.
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Xml;
using UnityEngine;

namespace DogSenses
{
    public class DogSensesMod : IModApi
    {
        public void InitMod(Mod _modInstance)
        {
            try { Settings.Load(Path.Combine(_modInstance.Path, "Settings.xml")); }
            catch (Exception e) { Log.Warning("[DogSenses] Settings.xml could not be read, using the defaults: " + e.Message); }
            try
            {
                ModEvents.GameUpdate.RegisterHandler(OnGameUpdate);
                ModEvents.GameStartDone.RegisterHandler(OnGameStartDone);
                ModEvents.WorldShuttingDown.RegisterHandler(OnWorldShuttingDown);
                Log.Out("[DogSenses] loaded (host/server side; needs K9Companion). Console: dogsenses help");
            }
            catch (Exception e)
            {
                Log.Warning("[DogSenses] init failed, feature off: " + e.Message);
            }
        }

        private static void OnGameUpdate(ref ModEvents.SGameUpdateData _data) { Senses.Update(); }
        private static void OnGameStartDone(ref ModEvents.SGameStartDoneData _data) { Senses.Reset(true); }
        private static void OnWorldShuttingDown(ref ModEvents.SWorldShuttingDownData _data) { Senses.Reset(false); }
    }

    // ------------------------------------------------------------------------------------------------------------
    // Tunables. Optional Settings.xml next to ModInfo.xml: <DogSenses><DayRange>18</DayRange>...</DogSenses>
    // ------------------------------------------------------------------------------------------------------------
    public static class Settings
    {
        public static bool Enabled = true;
        public static bool Debug = false;

        // what the dog can sense (metres, measured from the dog)
        public static float DayRange = 20f;
        public static float NightRange = 20f;            // As far as by day; darkness already hides more from you
        public static float GuardBonusPerLevel = 1f;     // K9 Guarding level 0-5 -> up to +5 m
        public static float WallFactor = 0.7f;           // no clear line from the dog's head: smell/hearing only
        public static float NoticeChance = 0.75f;        // each creature is rolled once: the dog misses about 1 in 4
        public static float NoticeChanceBusy = 0.4f;     // ... while it eats, drinks or rests
        public static float SleeperRange = 12f;
        public static float SleeperChance = 0f;          // No sleeper hints by default (0.5 to switch them on)
        public static float SleeperCooldown = 180f;
        public static float MaxHeightDiff = 10f;

        // when it is worth telling the owner
        public static float FightRadius = 8f;            // a hostile this close to the owner = a fight; also the closest it warns
        public static float OwnerMaxDistance = 30f;      // the dog only "talks" to an owner this close
        public static float MinScore = 0.5f;
        public static float MinScoreAtBase = 0.7f;       // In a land claim it also needs "hunting you" or "coming closer"
        public static float ViewHalfAngle = 50f;
        public static float DarkBrightness = 0.3f;       // World.GetLightBrightness below this = dim spot
        public static float DarkSeeDistance = 12f;       // owner without a light sees no further than this in the dim
        public static float LightSeeDistance = 20f;      // ... with a flashlight / helmet light on
        public static bool RemoteLightKnown = true;      // Set false if a remote owner's light toggle reaches the host late
        public static float RemoteSeeDistance = 16f;     // ... then remote owners use this one distance in the dim
        public static float FightCalm = 20f;
        public static float OwnerHurtQuiet = 10f;
        public static float DogHitQuiet = 15f;

        // how rare it stays
        public static float GrowlCooldown = 45f;
        public static float GrowlCooldownRandom = 30f;
        public static float OwnerCooldown = 30f;
        public static int BurstCount = 3;
        public static float BurstWindow = 360f;
        public static float BurstCooldown = 120f;
        public static int MaxGrowlsPerDay = 6;           // Budget per owner for one day (dawn to dusk)
        public static int MaxGrowlsPerNight = 5;         // ... and for one night (dusk to dawn)
        public static float TargetMemory = 300f;
        public static float SeenMemory = 30f;
        public static int MaxChecksPerTick = 24;
        public static float StareSeconds = 4f;
        public static float IdleMove = 0.3f;
        public static int IdleCallHoldSeconds = 60;      // No idle wolf call for this long after any cue

        // hurt
        public static float HurtFraction = 0.3f;
        public static float HurtOwnerDistance = 40f;
        public static int WhinesPerEpisode = 3;          // Then quiet until hit again, a new day, or you come back
        public static float WhineMin = 50f, WhineMax = 80f;
        public static float ReturnFar = 40f, ReturnNear = 15f;
        public static float WhimperMin = 25f, WhimperMax = 40f;
        public static int WhimpersFast = 6;
        public static float WhimperSlowMin = 120f, WhimperSlowMax = 180f;

        // blood moon
        public static bool Restless = true;
        public static bool Howl = false;                 // Off until a listening test finds a howl unlike its idle call
        public static int UneasyGapMinutes = 150;        // game minutes between moments, evening/night before
        public static int RestlessGapMinutes = 90;       // ... during the blood-moon day
        public static float UneasyChance = 0.5f;
        public static float RestlessChance = 0.6f;
        public static int UneasySoundsPerDay = 1;        // The other moments are a silent look-away
        public static float RestlessOwnerDistance = 20f;
        public static float HowlOwnerDistance = 40f;

        // sound groups (Config/sounds.xml of this modlet)
        public static string SndGrowl = "k9senses_growl";
        public static string SndWhine = "k9senses_whine";
        public static string SndWhimper = "k9senses_whimper";
        public static string SndUneasy = "k9senses_uneasy";
        public static string SndHowl = "k9senses_howl";

        public static void Load(string path)
        {
            if (!File.Exists(path)) return;
            XmlDocument doc = new XmlDocument();
            doc.Load(path);
            if (doc.DocumentElement == null) return;
            foreach (XmlNode n in doc.DocumentElement.ChildNodes)
            {
                if (n.NodeType != XmlNodeType.Element) continue;
                FieldInfo f = typeof(Settings).GetField(n.Name, BindingFlags.Public | BindingFlags.Static);
                if (f == null) { Log.Warning("[DogSenses] Settings.xml: unknown setting " + n.Name); continue; }
                try { f.SetValue(null, Convert.ChangeType(n.InnerText.Trim(), f.FieldType, CultureInfo.InvariantCulture)); }
                catch (Exception) { Log.Warning("[DogSenses] Settings.xml: bad value for " + n.Name); }
            }
        }
    }

    // ------------------------------------------------------------------------------------------------------------
    // Every K9Companion member this mod touches. Senses checks K9Bridge.Present() first, so without K9Companion
    // nothing here is ever called (one log line, no exception). If K9 is installed but changed, the first call
    // throws (TypeLoad / MissingMember) inside Senses' try/catch and the feature switches itself off.
    // ------------------------------------------------------------------------------------------------------------
    public struct DogView
    {
        public bool Adopted, Downed, Recovering, Passive;
        public int Order, CareActivity, GuardLevel;
        public float LastHitAt;
        public string Name;
        public EntityPlayer Owner;
    }

    public static class K9Bridge
    {
        private static int present;   // 0 not checked yet, 1 loaded, 2 missing
        private static bool missingLogged;

        // Is K9Companion.dll loaded? Looked up by assembly name only, so this method never touches a K9 type and
        // cannot throw when the mod is missing. Every mod DLL is loaded before the first game starts.
        public static bool Present()
        {
            if (present == 0)
            {
                present = 2;
                foreach (Assembly asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    if (asm.GetName().Name == "K9Companion") { present = 1; break; }
                }
                if (present == 2 && !missingLogged)
                {
                    missingLogged = true;
                    Log.Out("[DogSenses] K9Companion is not installed, so Dog's Senses has nothing to do (this is harmless).");
                }
            }
            return present == 1;
        }

        // NoInlining: K9 types stay inside these two methods, so a caller is never compiled against them.
        [MethodImpl(MethodImplOptions.NoInlining)]
        public static bool IsDog(Entity e) { return e is K9.EntityK9Companion; }

        [MethodImpl(MethodImplOptions.NoInlining)]
        public static bool Read(Entity e, out DogView v)
        {
            v = new DogView();
            K9.EntityK9Companion d = e as K9.EntityK9Companion;
            if (d == null || d.StateInvalid || d.State == null) return false;
            K9.K9State s = d.State;
            v.Adopted = s.Adopted;                       // K9State.get_Adopted: Owner.Length > 0
            v.Downed = s.Downed;
            v.Recovering = s.Recovering;
            v.Passive = s.Passive;
            v.Order = (int)s.Order;
            v.CareActivity = s.Care != null ? s.Care.Activity : 0;   // 0 ready, 1 eating, 2 drinking, 3 resting, 4 wandering
            v.GuardLevel = (s.Training != null && s.Training.XP != null && s.Training.XP.Length > 1) ? K9.K9Training.Level(s.Training.XP[1]) : 0;
            v.LastHitAt = d.LastHitAt;                   // Time.time of the last hit (EntityK9Companion.DamageEntity IL_015d)
            v.Name = s.Name;
            v.Owner = v.Adopted ? d.OwnerPlayer() : null; // matches K9State.Owner against the player's PrimaryId
            return true;
        }
    }

    // ------------------------------------------------------------------------------------------------------------
    // Runtime memory (not saved: after a reload the dog simply starts fresh)
    // ------------------------------------------------------------------------------------------------------------
    internal sealed class DogMemory
    {
        public int Id;
        public float NextThink;
        public Vector3 LastPos;
        public bool HasLastPos, Idle;
        public float LastGrowl = -9999f, LastSleeperGrowl = -9999f, CooldownJitter;
        public readonly List<float> Growls = new List<float>();
        public readonly Dictionary<int, float> LastDist = new Dictionary<int, float>();  // Per dog, not per owner
        // hurt / downed
        public bool WasDowned, HurtEpisode, OwnerWasFar;
        public int WhinesLeft, Whimpers, HurtDay = -1;
        public float NextWhine, NextWhimper, LastHitSeen = -100f;
        // stare / blood moon
        public int StareTarget = -1;
        public float StareUntil, ReaimAt, TurnBackAt;
        public int TurnBackOwner = -1;
        public ulong NextRestlessWorldTime;
        public int HowledForBmDay = -1, UneasySoundDay = -1, UneasySounds;
    }

    internal sealed class OwnerMemory
    {
        public int Id;
        public float LastGrowl = -9999f, HurtAt = -9999f, FightAt = -9999f;
        public int LastHealth = -1;
        public int BudgetPeriod = int.MinValue, BudgetUsed;
        public readonly Dictionary<int, float> Warned = new Dictionary<int, float>();   // creature -> when the dog growled at it
        public readonly Dictionary<int, float> Seen = new Dictionary<int, float>();     // creature -> when the owner last could see it
    }

    public static class Senses
    {
        private static bool disabled;
        private static readonly List<float> errorTimes = new List<float>();
        private static float nextFrameWork, nextScan;
        private static readonly Dictionary<int, DogMemory> dogs = new Dictionary<int, DogMemory>();
        private static readonly Dictionary<int, OwnerMemory> owners = new Dictionary<int, OwnerMemory>();
        private static readonly Dictionary<int, float> noticeRoll = new Dictionary<int, float>();   // One roll per creature
        private static readonly List<Entity> scratch = new List<Entity>();
        private static readonly List<int> keys = new List<int>();
        private static readonly System.Random rng = new System.Random();
        private static readonly FastTags<TagGroup.Global> HallucinationTags = FastTags<TagGroup.Global>.Parse("hallucination");
        public const string NightMomentsMarker = "buffNMThreat";

        public static bool Disabled { get { return disabled; } }
        public static int DogCount { get { return dogs.Count; } }

        // A new game re-arms the feature; the error budget is per game
        public static void Reset(bool rearm)
        {
            dogs.Clear();
            owners.Clear();
            noticeRoll.Clear();
            nextScan = 0f;
            nextFrameWork = 0f;
            if (rearm) { disabled = false; errorTimes.Clear(); }
        }

        public static void SetEnabled(bool on)
        {
            Settings.Enabled = on;
            if (on) { disabled = false; errorTimes.Clear(); }
        }

        // Called every frame by ModEvents.GameUpdate; real work at most 4x per second, each dog at most once per second.
        public static void Update()
        {
            if (disabled || !Settings.Enabled) return;
            float now = Time.time;
            if (now < nextFrameWork) return;
            nextFrameWork = now + 0.25f;
            try { Tick(now); }
            catch (Exception e) { Fail("tick", e); }
        }

        // 5 errors within 10 minutes, or K9 missing/changed, switch the feature off until the next game start.
        private static void Fail(string where, Exception e)
        {
            float now = Time.time;
            errorTimes.Add(now);
            for (int i = errorTimes.Count - 1; i >= 0; i--) if (now - errorTimes[i] > 600f) errorTimes.RemoveAt(i);
            Log.Warning("[DogSenses] " + where + " failed (" + errorTimes.Count + " in 10 min): " + e.GetType().Name + ": " + e.Message);
            bool k9Gone = e is TypeLoadException || e is MissingMemberException || e is FileNotFoundException;
            if (k9Gone || errorTimes.Count >= 5)
            {
                disabled = true;
                Log.Warning("[DogSenses] switched off for this game. The dog itself is not affected.");
            }
        }

        private static void Tick(float now)
        {
            GameManager gm = GameManager.Instance;
            World w = gm != null ? gm.World : null;
            if (w == null || w.IsRemote()) return;          // only the host/server decides (World.IsRemote = !ConnectionManager.IsServer)
            if (!K9Bridge.Present()) { disabled = true; return; }   // no K9Companion: nothing to do (logged once)
            if (now >= nextScan) { Rescan(w, now); nextScan = now + 5f; }
            foreach (DogMemory m in dogs.Values)
            {
                try
                {
                    if (m.ReaimAt > 0f && now >= m.ReaimAt) Reaim(w, m, now);
                    if (m.TurnBackAt > 0f && now >= m.TurnBackAt) TurnBack(w, m);
                    if (now < m.NextThink) continue;
                    m.NextThink = now + 1f;
                    Think(w, m, now);
                }
                catch (Exception e) { Fail("dog " + m.Id, e); if (disabled) return; }
            }
        }

        // every 5 s: find K9 dogs among loaded entities, forget unloaded ones, prune memories
        private static void Rescan(World w, float now)
        {
            List<Entity> list = w.Entities.list;
            for (int i = 0; i < list.Count; i++)
            {
                Entity e = list[i];
                if (e == null || !K9Bridge.IsDog(e) || dogs.ContainsKey(e.entityId)) continue;
                DogMemory m = new DogMemory();
                m.Id = e.entityId;
                m.NextThink = now + 1f + (e.entityId % 10) * 0.1f;   // stagger dogs
                dogs.Add(e.entityId, m);
            }
            keys.Clear();
            foreach (KeyValuePair<int, DogMemory> kv in dogs)
            {
                Entity e = w.GetEntity(kv.Key);
                if (e == null || e.IsDespawned) keys.Add(kv.Key);
            }
            for (int i = 0; i < keys.Count; i++) dogs.Remove(keys[i]);
            foreach (OwnerMemory om in owners.Values) PruneOwner(om, now);
            foreach (DogMemory m in dogs.Values) PruneIds(w, m.LastDist);
            keys.Clear();
            foreach (KeyValuePair<int, float> kv in noticeRoll) if (w.GetEntity(kv.Key) == null) keys.Add(kv.Key);
            for (int i = 0; i < keys.Count; i++) noticeRoll.Remove(keys[i]);
        }

        private static void PruneOwner(OwnerMemory om, float now)
        {
            keys.Clear();
            foreach (KeyValuePair<int, float> kv in om.Warned) if (now - kv.Value > Settings.TargetMemory) keys.Add(kv.Key);
            for (int i = 0; i < keys.Count; i++) om.Warned.Remove(keys[i]);
            keys.Clear();
            foreach (KeyValuePair<int, float> kv in om.Seen) if (now - kv.Value > Settings.SeenMemory * 4f) keys.Add(kv.Key);
            for (int i = 0; i < keys.Count; i++) om.Seen.Remove(keys[i]);
        }

        private static void PruneIds(World w, Dictionary<int, float> d)
        {
            keys.Clear();
            foreach (KeyValuePair<int, float> kv in d) if (w.GetEntity(kv.Key) == null) keys.Add(kv.Key);
            for (int i = 0; i < keys.Count; i++) d.Remove(keys[i]);
        }

        private static OwnerMemory OwnerMem(int id)
        {
            OwnerMemory om;
            if (!owners.TryGetValue(id, out om)) { om = new OwnerMemory(); om.Id = id; owners.Add(id, om); }
            return om;
        }

        private static void Think(World w, DogMemory m, float now)
        {
            EntityAlive dog = w.GetEntity(m.Id) as EntityAlive;
            if (dog == null || dog.IsDespawned || !dog.IsSpawned()) return;
            DogView v;
            if (!K9Bridge.Read(dog, out v) || !v.Adopted) { m.HasLastPos = false; return; }   // strays: nothing at all

            m.Idle = m.HasLastPos && (dog.position - m.LastPos).sqrMagnitude < Settings.IdleMove * Settings.IdleMove;
            m.LastPos = dog.position;
            m.HasLastPos = true;

            EntityPlayer owner = v.Owner;
            if (owner == null || owner.IsDead() || owner.IsSpectator) return;
            OwnerMemory om = OwnerMem(owner.entityId);
            int hp = owner.Health;
            if (om.LastHealth >= 0 && hp < om.LastHealth) om.HurtAt = now;
            om.LastHealth = hp;
            float ownerDist = Vector3.Distance(dog.position, owner.position);

            HurtCues(w, dog, v, m, ownerDist, now);
            if (v.Downed || v.Recovering) return;
            if (w.isEventBloodMoon) return;                                              // horde night: no extra noise
            if (dog.GetAttackTarget() != null || now - v.LastHitAt < Settings.DogHitQuiet) return;   // the dog is busy
            if (HowlCue(w, dog, m, ownerDist)) return;                                  // Before the 30 m and threat gates
            if (ownerDist > Settings.OwnerMaxDistance) return;                          // too far to tell anyone

            bool threatNear = SenseCues(w, dog, v, m, om, owner, now);
            if (!threatNear) BloodMoonCues(w, dog, v, m, owner, ownerDist, now);
        }

        // Keep the dog's own idle wolf call (SoundRandom, EntityAlive.OnUpdateEntity IL_020f-IL_02ff) away from our cues.
        private static void HoldIdleCalls(EntityAlive dog)
        {
            int ticks = Settings.IdleCallHoldSeconds * 20;
            if (dog.soundDelayTicks < ticks) dog.soundDelayTicks = ticks;
        }

        // ---- whine / whimper (an episode is capped; K9 heals only at its bed) ------------------------------
        private static void HurtCues(World w, EntityAlive dog, DogView v, DogMemory m, float ownerDist, float now)
        {
            if (v.Downed)
            {
                if (!m.WasDowned) { m.WasDowned = true; m.Whimpers = 0; m.NextWhimper = now + 3f; }
                HoldIdleCalls(dog);                                       // a downed dog does not howl at the moon between whimpers
                if (ownerDist <= Settings.HurtOwnerDistance && now >= m.NextWhimper)
                {
                    Play(dog, Settings.SndWhimper, "downed");
                    m.Whimpers++;
                    m.NextWhimper = now + (m.Whimpers < Settings.WhimpersFast ? Rand(Settings.WhimperMin, Settings.WhimperMax) : Rand(Settings.WhimperSlowMin, Settings.WhimperSlowMax));
                }
                return;
            }
            m.WasDowned = false;

            int max = dog.GetMaxHealth();
            bool hurt = max > 0 && dog.Health < max * Settings.HurtFraction;
            if (!hurt || v.CareActivity == 3) { m.HurtEpisode = false; m.WhinesLeft = 0; m.OwnerWasFar = false; return; }   // healed, or resting at its bed
            HoldIdleCalls(dog);

            if (ownerDist > Settings.ReturnFar) m.OwnerWasFar = true;
            if (dog.GetAttackTarget() != null || now - v.LastHitAt < 8f) { m.LastHitSeen = v.LastHitAt; return; }   // after the fight, not during it

            int today = GameUtils.WorldTimeToDays(w.worldTime);
            bool arm = false;
            if (!m.HurtEpisode) { m.HurtEpisode = true; arm = true; }
            if (v.LastHitAt > m.LastHitSeen + 0.01f) arm = true;                         // hit again since the last episode
            if (m.HurtDay >= 0 && today != m.HurtDay) arm = true;                       // a new day
            if (m.OwnerWasFar && ownerDist < Settings.ReturnNear) { arm = true; m.OwnerWasFar = false; }   // you came back
            m.LastHitSeen = v.LastHitAt;
            m.HurtDay = today;
            if (arm) { m.WhinesLeft = Settings.WhinesPerEpisode; m.NextWhine = now + 2f; }

            if (m.WhinesLeft > 0 && ownerDist <= Settings.HurtOwnerDistance && now >= m.NextWhine)
            {
                Play(dog, Settings.SndWhine, "hurt " + dog.Health + "/" + max);
                m.WhinesLeft--;
                m.NextWhine = now + Rand(Settings.WhineMin, Settings.WhineMax);
            }
        }

        // ---- growl at what the owner cannot see -----------------------------------------------------------
        // Returns true when any hostile is within sense range (keeps blood-moon restlessness quiet).
        private static bool SenseCues(World w, EntityAlive dog, DogView v, DogMemory m, OwnerMemory om, EntityPlayer owner, float now)
        {
            bool dark = w.IsDark();
            float range = (dark ? Settings.NightRange : Settings.DayRange) + Settings.GuardBonusPerLevel * v.GuardLevel;
            bool busy = v.CareActivity >= 1 && v.CareActivity <= 3;
            scratch.Clear();
            w.GetEntitiesInBounds(typeof(EntityAlive), new Bounds(dog.position, new Vector3(range * 2f, Settings.MaxHeightDiff * 2f, range * 2f)), scratch);

            bool anyNear = false, fight = false;
            EntityAlive best = null;
            float bestScore = 0f;
            bool bestSleeper = false, bestHunting = false, bestApproaching = false, bestMuffled = false;
            int checks = 0;
            Vector3 dogHead = dog.getHeadPosition();
            for (int i = 0; i < scratch.Count; i++)
            {
                EntityAlive a = scratch[i] as EntityAlive;
                if (!IsHostile(a, owner, dog)) continue;
                bool sleeper = a.IsSleeping;
                if (sleeper && Settings.SleeperChance <= 0f) continue;   // Sleepers are no news and no "fight"
                anyNear = true;
                int id = a.entityId;
                float dOwner = Vector3.Distance(a.position, owner.position);
                if (!sleeper && dOwner < Settings.FightRadius) { fight = true; continue; }
                if (fight) continue;                                    // a fight is on: nothing else matters this second
                float lastDist;
                bool approaching = m.LastDist.TryGetValue(id, out lastDist) && lastDist - dOwner >= 1f;
                m.LastDist[id] = dOwner;
                float t;
                if (om.Warned.TryGetValue(id, out t) && now - t < Settings.TargetMemory) continue;   // told once already
                if (dOwner < Settings.FightRadius) continue;
                bool nmThreat = a.Buffs != null && a.Buffs.HasBuff(NightMomentsMarker);
                if (!nmThreat && NoticeRoll(id) >= (busy ? Settings.NoticeChanceBusy : Settings.NoticeChance)) continue;   // the dog missed it
                if (++checks > Settings.MaxChecksPerTick) continue;    // cap the raycasts in a crowd

                if (OwnerCanSee(w, owner, a, dOwner, dark)) { om.Seen[id] = now; continue; }   // known: no news
                if (om.Seen.TryGetValue(id, out t) && now - t < Settings.SeenMemory) continue;

                bool wall = !ClearLine(w, dogHead, a.getHeadPosition());
                float limit = sleeper ? Mathf.Min(Settings.SleeperRange, range) : (wall ? range * Settings.WallFactor : range);
                if (Vector3.Distance(a.position, dog.position) > limit) continue;
                if (Mathf.Abs(a.position.y - dog.position.y) > Settings.MaxHeightDiff) continue;
                if (sleeper && (now - m.LastSleeperGrowl < Settings.SleeperCooldown || NoticeRoll(id) >= Settings.SleeperChance)) continue;

                EntityAlive tgt = a.GetAttackTarget();
                bool hunting = tgt == owner || tgt == dog;
                bool human = !(a is EntityZombie) && !(a is EntityEnemyAnimal);
                float s = Rules.Score(human, dOwner, Settings.FightRadius, range, hunting, approaching, sleeper);
                if (s > bestScore) { bestScore = s; best = a; bestSleeper = sleeper; bestHunting = hunting; bestApproaching = approaching; bestMuffled = wall || sleeper; }
            }

            if (fight || now - om.HurtAt < Settings.OwnerHurtQuiet) { om.FightAt = now; return anyNear; }
            if (now - om.FightAt < Settings.FightCalm) return anyNear;
            if (best == null || bestScore < Settings.MinScore) return anyNear;
            if (owner.AttachedToEntity != null) return anyNear;                      // driving: the dog cannot keep up anyway
            if (AtBase(w, owner) && (bestScore < Settings.MinScoreAtBase || !(bestHunting || bestApproaching))) return anyNear;
            if (!CooldownReady(m, om, now)) return anyNear;
            int period = Rules.Period(GameUtils.WorldTimeToDays(w.worldTime), GameUtils.WorldTimeToHours(w.worldTime), dark, w.DawnHour);
            if (om.BudgetPeriod != period) { om.BudgetPeriod = period; om.BudgetUsed = 0; }
            if (om.BudgetUsed >= (dark ? Settings.MaxGrowlsPerNight : Settings.MaxGrowlsPerDay)) return anyNear;

            if (m.Idle && v.CareActivity == 0)
            {
                dog.SeekYawToPos(best.position, 30f);       // the same call vanilla melee AI uses to face a target
                m.StareTarget = best.entityId;
                m.StareUntil = now + Settings.StareSeconds;
                m.ReaimAt = now + 1.5f;
            }
            Play(dog, Settings.SndGrowl, "at " + EntityClass.GetEntityClassName(best.entityClass) + "#" + best.entityId + " score=" + bestScore.ToString("F2", CultureInfo.InvariantCulture) + (bestMuffled ? " behind-wall" : "") + (dark ? " dark" : ""));
            om.Warned[best.entityId] = now;
            om.LastGrowl = now;
            om.BudgetUsed++;
            m.LastGrowl = now;
            if (bestSleeper) m.LastSleeperGrowl = now;
            m.Growls.Add(now);
            m.CooldownJitter = Rand(0f, Settings.GrowlCooldownRandom);
            return anyNear;
        }

        // In any land claim or trader area (World.CanPlaceBlockAt(pos, null, false) is false there).
        private static bool AtBase(World w, EntityPlayer owner)
        {
            return !w.CanPlaceBlockAt(World.worldToBlockPos(owner.position), null, false);
        }

        private static float NoticeRoll(int id)
        {
            float r;
            if (!noticeRoll.TryGetValue(id, out r)) { r = (float)rng.NextDouble(); noticeRoll[id] = r; }
            return r;
        }

        private static bool CooldownReady(DogMemory m, OwnerMemory om, float now)
        {
            if (now - om.LastGrowl < Settings.OwnerCooldown) return false;
            for (int i = m.Growls.Count - 1; i >= 0; i--) if (now - m.Growls[i] > Settings.BurstWindow) m.Growls.RemoveAt(i);
            float cd = Rules.GrowlCooldown(m.Growls.Count, Settings.BurstCount, Settings.GrowlCooldown, m.CooldownJitter, Settings.BurstCooldown);
            return now - m.LastGrowl >= cd;
        }

        // Zombies, dangerous animals and bandits. Never players, dogs, pets, flying things, traders, hired NPCs, foxes or
        // Atmospheric Weather's see-through storm ghosts.
        public static bool IsHostile(EntityAlive a, EntityPlayer owner, EntityAlive dog)
        {
            if (a == null || a == dog || a.IsDead() || a.IsDespawned || !a.IsSpawned()) return false;
            if (a.HasAnyTags(HallucinationTags)) return false;       // OS3: AW hallucination classes carry tag "hallucination"
            if (a is EntityPlayer || K9Bridge.IsDog(a)) return false;
            if (a is EntityFlying) return false;                       // vultures, swarms, flying zombies
            if (a is EntityZombie) return true;                        // every zombie (EntityZombie : EntityHuman : EntityEnemy)
            if (a.belongsPlayerId > 0) return false;                   // pets / owned things
            bool hates = FactionManager.Instance != null && FactionManager.Instance.GetRelationshipTier(a, owner) == FactionManager.Relationship.Hate;
            EntityClass ec;
            if (a is EntityEnemyAnimal)                                // Enemy AND hates people (wolves yes, foxes no)
                return EntityClass.list.TryGetValue(a.entityClass, out ec) && ec.bIsEnemyEntity && hates;
            if (a is EntityEnemy || a is EntityNPC)                    // vanilla/SCore bandits; SCore EntityAliveSDXV4 bandits
                return hates;
            return false;
        }

        // Could the owner see it right now? Look cone + light + a block-only line of sight.
        public static bool OwnerCanSee(World w, EntityPlayer owner, EntityAlive a, float dOwner, bool dark)
        {
            if (dOwner > 60f) return false;
            Vector3 eye = owner.getHeadPosition();
            Vector3 head = a.getHeadPosition();
            if (Vector3.Angle(owner.GetLookVector(), head - eye) > Settings.ViewHalfAngle) return false;
            if (dark || w.GetLightBrightness(World.worldToBlockPos(head)) < Settings.DarkBrightness)
            {
                float see;
                if (!Settings.RemoteLightKnown && !(owner is EntityPlayerLocal)) see = Settings.RemoteSeeDistance;
                else see = owner.GetLightLevel() > 0f ? Settings.LightSeeDistance : Settings.DarkSeeDistance;   // held/activated light
                if (dOwner > see) return false;
            }
            return ClearLine(w, eye, head) || ClearLine(w, eye, a.position + Vector3.up * 0.9f);
        }

        // true when no BLOCK is between the two points (same Voxel.Raycast overload as EntityAlive.CanSee(Vector3)).
        // That raycast also stops at entity colliders (the dog's own body, the owner, another zombie), so a hit
        // that is not a block or terrain is stepped through, at most 3 times.
        public static bool ClearLine(World w, Vector3 from, Vector3 to)
        {
            for (int hop = 0; hop < 4; hop++)
            {
                Vector3 d = to - from;
                float len = d.magnitude;
                if (len < 0.6f) return true;
                Vector3 dir = d / len;
                if (!Voxel.Raycast(w, new Ray(from, dir), len - 0.5f, false, false)) return true;
                if (GameUtils.IsBlockOrTerrain(Voxel.voxelRayHitInfo.tag)) return false;
                from = Voxel.voxelRayHitInfo.hit.pos + dir * 0.3f;
            }
            return false;
        }

        private static void Reaim(World w, DogMemory m, float now)
        {
            m.ReaimAt = 0f;
            if (now > m.StareUntil || m.StareTarget < 0) return;
            EntityAlive dog = w.GetEntity(m.Id) as EntityAlive;
            EntityAlive t = w.GetEntity(m.StareTarget) as EntityAlive;
            if (dog == null || t == null || t.IsDead()) return;
            if ((dog.position - m.LastPos).sqrMagnitude > Settings.IdleMove * Settings.IdleMove) return;   // moving: K9 steers
            dog.SeekYawToPos(t.position, 30f);
        }

        // ---- the howl (off by default) ------------------------------------------------------------------------------
        private static bool HowlCue(World w, EntityAlive dog, DogMemory m, float ownerDist)
        {
            if (!Settings.Howl || !Settings.Restless) return false;
            int bmDay = GameStats.GetInt(EnumGameStats.BloodMoonDay);
            if (bmDay <= 1 || m.HowledForBmDay == bmDay || ownerDist > Settings.HowlOwnerDistance) return false;
            ulong wt = w.worldTime;
            if (!Rules.HowlWindow(GameUtils.WorldTimeToDays(wt), GameUtils.WorldTimeToHours(wt), bmDay, w.DuskHour)) return false;
            m.HowledForBmDay = bmDay;
            Play(dog, Settings.SndHowl, "howl, blood moon day " + bmDay);
            m.NextRestlessWorldTime = wt + 1000UL;                         // no look-away in the same game hour
            return true;
        }

        // ---- restless before a blood moon --------------------------------------------------------------------
        private static void BloodMoonCues(World w, EntityAlive dog, DogView v, DogMemory m, EntityPlayer owner, float ownerDist, float now)
        {
            if (!Settings.Restless) return;
            int bmDay = GameStats.GetInt(EnumGameStats.BloodMoonDay);
            if (bmDay <= 1) return;
            ulong wt = w.worldTime;
            int day = GameUtils.WorldTimeToDays(wt);
            int hour = GameUtils.WorldTimeToHours(wt);
            int phase = Rules.BloodMoonPhase(day, hour, bmDay, w.DuskHour, w.DawnHour);
            if (phase == Rules.PhaseNone) return;
            bool bmDaytime = phase == Rules.PhaseBloodMoonDay;
            if (ownerDist > Settings.RestlessOwnerDistance || !m.Idle || v.CareActivity != 0) return;
            int max = dog.GetMaxHealth();
            if (max > 0 && dog.Health < max * Settings.HurtFraction) return;
            if (wt < m.NextRestlessWorldTime) return;
            int gap = bmDaytime ? Settings.RestlessGapMinutes : Settings.UneasyGapMinutes;
            m.NextRestlessWorldTime = wt + Rules.GameMinutes(gap);         // 1000 world-time units = 1 game hour
            if (rng.NextDouble() > (bmDaytime ? Settings.RestlessChance : Settings.UneasyChance)) return;

            float turn = (rng.Next(2) == 0 ? -1f : 1f) * (100f + (float)rng.NextDouble() * 60f);
            dog.SeekYaw(dog.rotation.y + turn, 0f, 35f);                   // looks away at nothing...
            if (m.UneasySoundDay != day) { m.UneasySoundDay = day; m.UneasySounds = 0; }
            if (m.UneasySounds < Settings.UneasySoundsPerDay)
            {
                m.UneasySounds++;
                Play(dog, Settings.SndUneasy, bmDaytime ? "restless (blood moon today)" : "uneasy (blood moon tomorrow)");
            }
            else if (Settings.Debug) Log.Out("[DogSenses] dog#" + dog.entityId + " silent look-away (blood moon " + (bmDaytime ? "today" : "tomorrow") + ")");
            m.TurnBackAt = now + 2.5f;                                     // ...then back to its person
            m.TurnBackOwner = owner.entityId;
        }

        private static void TurnBack(World w, DogMemory m)
        {
            m.TurnBackAt = 0f;
            EntityAlive dog = w.GetEntity(m.Id) as EntityAlive;
            Entity o = w.GetEntity(m.TurnBackOwner);
            if (dog == null || o == null) return;
            if ((dog.position - m.LastPos).sqrMagnitude > Settings.IdleMove * Settings.IdleMove) return;
            dog.SeekYawToPos(o.position, 35f);
        }

        // ---- output --------------------------------------------------------------------------------------------
        // Entity.PlayOneShot -> Audio.Manager.BroadcastPlay: the host hears it locally, the server sends NetPackageAudio to every
        // client within 256 m; each client plays it positionally on the dog. Our sound groups carry no <Noise>, so the AI and
        // WalkerSim ignore them (noise volume 0).
        private static void Play(EntityAlive dog, string sound, string why)
        {
            if (string.IsNullOrEmpty(sound)) return;
            dog.PlayOneShot(sound, false, false, false, null, 1f);
            HoldIdleCalls(dog);
            if (Settings.Debug) Log.Out("[DogSenses] dog#" + dog.entityId + " " + sound + " " + why);
        }

        public static bool PlayTest(EntityPlayer me, string sound)
        {
            EntityAlive dog = FindDogOf(me);
            if (dog == null) return false;
            dog.PlayOneShot(sound, false, false, false, null, 1f);
            return true;
        }

        public static EntityAlive FindDogOf(EntityPlayer me)
        {
            World w = GameManager.Instance != null ? GameManager.Instance.World : null;
            if (w == null || me == null) return null;
            EntityAlive best = null;
            float bd = float.MaxValue;
            List<Entity> list = w.Entities.list;
            for (int i = 0; i < list.Count; i++)
            {
                EntityAlive e = list[i] as EntityAlive;
                if (e == null || !K9Bridge.IsDog(e)) continue;
                DogView v;
                if (!K9Bridge.Read(e, out v) || v.Owner != me) continue;
                float d = (e.position - me.position).sqrMagnitude;
                if (d < bd) { bd = d; best = e; }
            }
            return best;
        }

        public static string Status(World w)
        {
            float now = Time.time;
            string s = "DogSenses: " + (disabled ? "OFF (errors)" : (Settings.Enabled ? "on" : "off")) + ", dogs tracked " + dogs.Count
                + ", next blood moon day " + GameStats.GetInt(EnumGameStats.BloodMoonDay) + ", today " + GameUtils.WorldTimeToDays(w.worldTime);
            foreach (DogMemory m in dogs.Values)
            {
                Entity e = w.GetEntity(m.Id);
                DogView v;
                if (e == null || !K9Bridge.Read(e, out v)) continue;
                s += "\n  dog#" + m.Id + " '" + v.Name + "' adopted=" + v.Adopted + " downed=" + v.Downed
                    + " owner=" + (v.Owner != null ? v.Owner.EntityName : "-")
                    + " ownerDist=" + (v.Owner != null ? Vector3.Distance(e.position, v.Owner.position).ToString("F1", CultureInfo.InvariantCulture) : "-")
                    + " idle=" + m.Idle + " lastGrowl=" + (m.LastGrowl < 0f ? "never" : ((int)(now - m.LastGrowl)) + "s ago")
                    + " growls(6min)=" + m.Growls.Count + " whinesLeft=" + m.WhinesLeft;
            }
            foreach (OwnerMemory om in owners.Values) s += "\n  owner#" + om.Id + " growls this period=" + om.BudgetUsed;
            return s;
        }

        private static float Rand(float a, float b) { return a + (float)rng.NextDouble() * (b - a); }
    }

    // ------------------------------------------------------------------------------------------------------------
    // Console: dogsenses status | test <sound> | debug | on | off | behind <m>
    // ------------------------------------------------------------------------------------------------------------
    public class ConsoleCmdDogSenses : ConsoleCmdAbstract
    {
        public override string[] getCommands() { return new string[] { "dogsenses" }; }

        public override string getDescription() { return "Dog's Senses: status, sound test, debug log, on/off."; }

        public override string getHelp()
        {
            return "dogsenses status - dogs, owners, cooldowns, next blood moon day\n"
                + "dogsenses test growl|whine|whimper|uneasy|howl - your nearest adopted dog plays that sound now\n"
                + "dogsenses debug - toggle one log line per decision\n"
                + "dogsenses on | off - switch the feature for this session\n"
                + "dogsenses behind <metres> - prints a spawnentityat line for a spot behind you (testing)";
        }

        public override int DefaultPermissionLevel { get { return 0; } }

        public override void Execute(List<string> _params, CommandSenderInfo _senderInfo)
        {
            try
            {
                World w = GameManager.Instance != null ? GameManager.Instance.World : null;
                if (w == null || w.IsRemote()) { Say("Run this on the host or server in a loaded world."); return; }
                if (!K9Bridge.Present()) { Say("Dog's Senses: K9Companion is not installed, so there is nothing to do."); return; }
                EntityPlayer me = null;
                if (_senderInfo.RemoteClientInfo != null) me = w.GetEntity(_senderInfo.RemoteClientInfo.entityId) as EntityPlayer;
                else me = w.GetPrimaryPlayer();
                string verb = _params.Count > 0 ? _params[0].ToLowerInvariant() : "status";
                if (verb == "status") { Say(Senses.Status(w)); return; }
                if (verb == "debug") { Settings.Debug = !Settings.Debug; Say("debug log " + (Settings.Debug ? "on" : "off")); return; }
                if (verb == "on" || verb == "off") { Senses.SetEnabled(verb == "on"); Say("Dog's Senses " + verb); return; }
                if (verb == "test" && _params.Count > 1)
                {
                    string snd = SoundFor(_params[1].ToLowerInvariant());
                    Say(Senses.PlayTest(me, snd) ? "played " + snd : "no adopted dog of yours is loaded");
                    return;
                }
                if (verb == "behind" && me != null)
                {
                    float d = _params.Count > 1 ? float.Parse(_params[1], CultureInfo.InvariantCulture) : 20f;
                    Vector3 f = me.GetLookVector(); f.y = 0f;
                    if (f.sqrMagnitude < 0.01f) f = Vector3.forward;
                    Vector3 p = me.position - f.normalized * d;
                    Say(string.Format(CultureInfo.InvariantCulture, "spawnentityat zombieBoe {0:F0} {1:F0} {2:F0}", p.x, p.y + 1f, p.z));
                    return;
                }
                Say(getHelp());
            }
            catch (Exception e) { Say("dogsenses: " + e.Message); }
        }

        private static string SoundFor(string k)
        {
            if (k == "whine") return Settings.SndWhine;
            if (k == "whimper") return Settings.SndWhimper;
            if (k == "uneasy") return Settings.SndUneasy;
            if (k == "howl") return Settings.SndHowl;
            return Settings.SndGrowl;
        }

        private static void Say(string s) { SdtdConsole.Instance.Output(s); }
    }
}

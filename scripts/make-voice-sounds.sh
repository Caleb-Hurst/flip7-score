#!/bin/sh
# Records the voice clips in sounds/ with macOS's built-in `say` voices.
# Each line is: <sound name>|<voice>|<what to say>
# The app picks at random between these and the synthesized versions.
# Add your own clips by dropping .m4a/.mp3/.wav files into sounds/<name>/.
set -e
cd "$(dirname "$0")/.."

while IFS='|' read -r name voice text; do
  [ -z "$name" ] && continue
  case "$name" in \#*) continue ;; esac
  mkdir -p "sounds/$name"
  slug=$(printf '%s-%s' "$voice" "$text" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9' '-' | sed 's/-$//' | cut -c1-40)
  tmp=$(mktemp -t flip7voice).aiff
  say -v "$voice" -o "$tmp" "$text"
  afconvert -f m4af -d aac -b 64000 "$tmp" "sounds/$name/voice-$slug.m4a"
  rm -f "$tmp"
  echo "sounds/$name/voice-$slug.m4a"
done <<'EOF'
# Bust
trombone|Bad News|Womp womp. Busted.
trombone|Fred|Oh no. Not again.
trombone|Zarvox|Bust detected.
trombone|Whisper|Ouch. That's gotta hurt.
trombone|Ralph|Yikes!
trombone|Daniel|Unlucky, mate.
# Flip 7
airhorn|Superstar|Flip seven, baby!
airhorn|Good News|Let's go!
airhorn|Daniel|Absolutely unbelievable!
airhorn|Albert|Seven cards! Seven!
# Crossing 200
victory|Good News|We have a winner!
victory|Cellos|Champion of the table
victory|Daniel|All hail the champion.
# New leader
fanfare|Albert|New leader!
fanfare|Junior|Look who's on top now.
fanfare|Samantha|Move over. There's a new boss.
# New clown in last place
honk|Jester|Clown alert!
honk|Boing|Honk honk!
# Confessing to cheating
buzzer|Zarvox|Cheater detected.
buzzer|Whisper|Shame. Shame. Shame.
# Removing a player
flush|Bells|Bye bye.
flush|Wobble|See ya!
# Reset / new game
slide|Ralph|Here we go again.
# Taunts
laugh|Jester|Ha ha ha ha ha!
laugh|Trinoids|Ha. Ha. Ha.
laugh|Bahh|Ha ha ha ha!
laugh|Fred|Ho ho ho ho!
bruh|Fred|Bruh.
bruh|Ralph|Bruhhh.
bruh|Albert|Bro. Really?
boo|Bahh|Booooo!
boo|Whisper|Boooo. Get off the stage.
boo|Bad News|Boo. Boo. Boo.
moo|Bahh|Moooooo.
quack|Fred|Quack. Quack.
chicken|Trinoids|Bawk bawk bawk!
kiss|Kathy|Mwah!
snore|Whisper|Zzzzz.
meow|Junior|Meow.
bark|Ralph|Woof! Woof!
whistle|Superstar|Well hello there.
EOF

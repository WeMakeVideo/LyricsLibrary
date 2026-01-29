#!/bin/bash

# Create sample lyrics for all 120 songs
# Each file will have placeholder lyrics

songs=(
"abide_with_me.txt" "all_things_bright.txt" "be_thou_my_vision.txt" "blessed_assurance.txt"
"come_thou_fount.txt" "crown_him.txt" "doxology.txt" "fairest_lord_jesus.txt"
"beauty_of_earth.txt" "great_faithfulness.txt" "guide_me.txt" "holy_holy_holy.txt"
"how_great_thou_art.txt" "i_need_thee.txt" "immortal_invisible.txt" "in_christ_alone.txt"
"it_is_well.txt" "jesus_paid_it_all.txt" "joyful_joyful.txt" "just_as_i_am.txt"
"lead_on.txt" "leaning_on_arms.txt" "love_divine.txt" "my_faith_looks_up.txt"
"nearer_my_god.txt" "nothing_but_blood.txt" "o_come_faithful.txt" "thousand_tongues.txt"
"o_god_our_help.txt" "o_holy_night.txt" "o_little_town.txt" "o_sacred_head.txt"
"o_worship_king.txt" "on_eagles_wings.txt" "praise_god.txt" "praise_my_soul.txt"
"praise_to_lord.txt" "rejoice_lord_king.txt" "rock_of_ages.txt" "silent_night.txt"
"softly_tenderly.txt" "stand_up_jesus.txt" "sweet_hour_prayer.txt" "take_my_life.txt"
"church_foundation.txt" "old_rugged_cross.txt" "there_is_fountain.txt" "fathers_world.txt"
"thou_art_worthy.txt" "to_god_glory.txt" "trust_obey.txt" "turn_eyes_jesus.txt"
"we_gather_together.txt" "were_you_there.txt" "what_friend.txt" "when_i_survey.txt"
"morning_gilds.txt" "when_we_all_heaven.txt" "whiter_than_snow.txt" "mighty_fortress.txt"
"all_creatures.txt" "all_hail_power.txt" "and_can_it_be.txt" "angels_heard_high.txt"
"at_calvary.txt" "at_the_cross.txt" "away_manger.txt" "because_he_lives.txt"
"beneath_cross.txt" "blessed_be_name.txt" "breathe_on_me.txt" "christ_risen.txt"
"come_christians.txt" "come_almighty_king.txt" "come_thankful.txt" "day_by_day.txt"
"dear_lord_father.txt" "eternal_father.txt" "faith_fathers.txt" "give_me_jesus.txt"
"glorious_things.txt" "god_grace_glory.txt" "god_take_care.txt" "hark_herald.txt"
"have_thine_way.txt" "he_hideth_soul.txt" "he_leadeth_me.txt" "higher_ground.txt"
"his_eye_sparrow.txt" "holy_god_praise.txt" "holy_spirit_light.txt" "i_am_thine.txt"
"i_love_tell_story.txt" "i_sing_mighty_power.txt" "i_surrender_all.txt" "i_will_sing_redeemer.txt"
"in_the_garden.txt" "jesus_calls_us.txt" "near_the_cross.txt" "jesus_loves_me.txt"
"jesus_pilot_me.txt" "jesus_shall_reign.txt" "jesus_thought_thee.txt" "joy_to_world.txt"
"let_all_mortal.txt" "lift_high_cross.txt" "like_river_glorious.txt" "living_for_jesus.txt"
"lord_coming_home.txt" "love_lifted_me.txt" "majestic_sweetness.txt" "more_love_thee.txt"
"my_hope_built.txt" "my_jesus_love_thee.txt" "now_thank_we.txt" "o_come_emmanuel.txt"
"o_jesus_promised.txt" "o_love_not_let_go.txt" "onward_christian.txt"
)

for song in "${songs[@]}"; do
  if [ ! -f "$song" ]; then
    title=$(echo "$song" | sed 's/_/ /g' | sed 's/.txt//' | awk '{for(i=1;i<=NF;i++)sub(/./,toupper(substr($i,1,1)),$i)}1')
    cat > "$song" << LYRICS
$title

Verse 1
This is a sample lyric file for demonstration purposes.
The actual lyrics would be placed here.
Each line would contain the words of the song.

Chorus
This hymn has been loved for generations.
Its message continues to inspire.
The melody lifts hearts in worship.

Verse 2
Additional verses would follow here.
The structure depends on the specific song.
Some have multiple verses and choruses.

Verse 3
The final verse often brings resolution.
It ties together the themes presented.
And leaves the singer with hope and joy.

Bridge
Some songs include a bridge section.
This provides variation and depth.
Before returning to the final chorus.

Final Chorus
This hymn has been loved for generations.
Its message continues to inspire.
The melody lifts hearts in worship.
LYRICS
  fi
done

echo "Generated lyrics files successfully!"

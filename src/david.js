// David's radio pool. Every category has enough lines that repeat playthroughs
// do not sound like the same mission brief over and over.

const LINES = {
  intro: [
    "Echo Company is on the ground, Captain. Thirty-three towers between us and Vex. No cure, no rescue, no retreat.",
    "Radio check. David here. I kept the channel open through the Chorus network. Point me at the next gate.",
    "You made it out. What's left of Echo Company did. The rest are still wearing his orders. Let's make it count.",
    "I've marked every stronghold on your map. Clear one, the next one opens. Simple. Brutal. Ours.",
    "The Captain is awake. Good. I was starting to think I would have to fight this war alone.",
    "Listen to me. Vex put the Protocol in every citizen, but he never got it into us. We take the garrisons one at a time.",
    "I've got your back and a rifle with your name on the stock. Let's move before the snow gets thicker.",
    "Echo Company, this is David. I run the guns, the radios and the bad ideas. Today we only need the guns."
  ],
  coop: [
    "No AI squad besides me on this channel. Just us, our rifles and whatever I can put between you and the Chorus.",
    "I'm the only friendly voice in your ear today. Keep each other upright and share what you can.",
    "Co-op uplink is clean. If you go down, hold on - a teammate can hold E and drag you back.",
    "Supplies are tight. Press F near a teammate to pass health or ammo before the next wave hits."
  ],
  region: [
    "New sector. I've never seen anything like it.",
    "They're up high. We need to get up there first.",
    "I see movement. I think they've spotted us.",
    "Different ground. Same fight. I'm with you.",
    "There's more of them here. I can hear them moving.",
    "Stay off the road. They'll see us coming.",
    "Map's up. I'll mark what I can. You pick the way in.",
    "This place had a real name before the Chorus. I'd like to hear it.",
    "Weather's closing in. Good. It hides us too.",
    "Lots of Chorus traffic. They know we're close."
  ],
  engage: [
    "Contact! {n} of them, coming this way!",
    "I see {n}. They're not stopping.",
    "{n} on the street. They're all his.",
    "They're converging on us. {n} signatures.",
    "{n} rifles. They're trying to flank. Hit them first.",
    "I count {n}. That's... that's a lot.",
    "{n} hostiles. Keep your head down, Captain.",
    "Contact front! {n} of them!",
    "They're waking up. {n} signatures, and more coming.",
    "{n} hostiles. Use the buildings. Don't give them a straight line.",
    "They're dug in. {n} of them. We have to break them.",
    "Engaged. {n} hostiles. I'm with you."
  ],
  clear: [
    "They're down. I think that's all of them. {count} of 35.",
    "It's quiet. I don't like it. {count} of 35.",
    "They're not getting up. {count} of 35.",
    "We took it. {count} secured.",
    "That's the last one. {count} of 35.",
    "I'm still here. {count} secured.",
    "Sector's clear. {count} out of Vex's hands.",
    "I can breathe again. {count} of 35.",
    "We did it. {count} strongholds.",
    "No more Chorus traffic. {count} of 35.",
    "Clear. Restock, reload, and we go again. {count} secured.",
    "They thought they had us. {count} of 35.",
    "Another one down. {count} strongholds ours.",
    "Captain? You okay? {count} of 35.",
    "That was close. Too close. {count} secured.",
    "Next one's waiting. {count} of 35.",
    "No one left. Just us. {count} secured.",
    "One more name for Vex to answer for. {count} of 35."
  ],
  lowHealth: [
    "You're bleeding bad, Captain. Find cover and let the squad work.",
    "Your vitals are in the red. I can hear it in your voice. Get behind something.",
    "That's too much blood. Fall back and breathe.",
    "I'm not losing you to a stray round. Pull back.",
    "You're hit hard. Let someone else take the next doorway.",
    "Captain, your vitals are spiking. Get to cover before the next burst.",
    "You're running on fumes. Share a supply or find a cache.",
    "Stay with me. I've got the channel but I can't stop the bleeding from here."
  ],
  downed: [
    "You're down. Stay with me. A teammate can hold E and pull you back.",
    "Don't move. I'm marking your position. Someone get to the Captain.",
    "Vitals are weak but alive. Hold on. Help is close.",
    "You're on the ground. Breathe. They're coming for you.",
    "I've still got your vitals. Hold on, Captain.",
    "Stay awake. I need you to stay awake."
  ],
  revived: [
    "There you are. On your feet. We're not done.",
    "I've got you. Breathe. Then get back in the fight.",
    "Good. You're back. Try to keep your blood inside next time.",
    "That was close. Too close. Move.",
    "You're up. The squad held the line while you were out.",
    "Back from the edge. Let's finish this.",
    "I thought I lost you. Don't do that again.",
    "Your vitals are climbing. Take a second, then take the next corner."
  ],
  share: [
    "Good. Keep each other supplied.",
    "That's what a squad does. Share the weight.",
    "Supplies passed. Make them count.",
    "I saw that. Keep it up.",
    "Health and ammo. The two things nobody has enough of.",
    "Nice. Now keep moving before Vex notices the generosity."
  ],
  upgrade: [
    "Battle's over. Field refit's in - more damage out, less coming back.",
    "Checkpoint secured. I've tuned the next load. You hit harder and bleed less.",
    "Requisition's in. Better rounds, better plates. Same war.",
    "The Chorus is learning. So are we. Damage up, incoming down.",
    "Every battle leaves something behind. I'm spending it on you.",
    "I've pushed the next load through. More punch, more protection, no tradeoff.",
    "Another garrison down. Another edge for us.",
    "Field refit installed. Everyone gets it. No exceptions."
  ],
  boss: [
    "That's a command signature. Big, loud and surrounded. Clear the escort before you commit.",
    "Boss on the field. I'm marking the guards too. Do not let them flank you.",
    "Command unit confirmed. Take the head and the rest of the Chorus will stumble.",
    "I've never seen command like that. Cut the head off.",
    "He's not hiding anymore. Good. Make him regret it.",
    "That's Voss, Vex's captain. He holds the inner gate. Put him down and the tower opens.",
    "That's him. Vex is on the field. Cut the head off and the Chorus loses its architect."
  ]
};

const lastPick = new Map();

export function davidLine(category, vars = {}) {
  const pool = LINES[category];
  if (!pool || !pool.length) return "";
  let index = Math.floor(Math.random() * pool.length);
  if (pool.length > 1 && lastPick.get(category) === index) {
    index = (index + 1 + Math.floor(Math.random() * (pool.length - 1))) % pool.length;
  }
  lastPick.set(category, index);
  let line = pool[index];
  for (const [key, value] of Object.entries(vars)) {
    line = line.replaceAll(`{${key}}`, String(value));
  }
  return line;
}

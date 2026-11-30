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
    "New place. Looks weird. I don't like it.",
    "They're up high. We should go up there.",
    "I see someone moving. Probably a bad guy.",
    "Different place, same job. I'm right behind you.",
    "There's a lot of them here. I can hear them talking.",
    "Stay off the road. They'll see us.",
    "Map's up. I'll mark what I can. You pick where we go.",
    "This place had a name before all this. I wanna hear it.",
    "Weather's getting worse. Good. They can't see us either.",
    "Lots of Chorus talk. They know we're here."
  ],
  engage: [
    "Contact! {n} of them, coming this way!",
    "I see {n}. They're not stopping.",
    "{n} on the street. All his.",
    "They're coming at us. {n} of them.",
    "{n} rifles. They're trying to get around us. Hit them first.",
    "I count {n}. That's a lot of guys.",
    "{n} hostiles. Keep your head down, Captain.",
    "Contact front! {n} of them!",
    "They're waking up. {n} signatures, and more coming.",
    "{n} hostiles. Use the buildings. Don't give them a straight line.",
    "They're dug in. {n} of them. We have to break them.",
    "Okay, {n} hostiles. Let's show them what we've got!"
  ],
  clear: [
    "They're down. I think that's all of them. {count} of 35.",
    "It's quiet. I don't like it. {count} of 35.",
    "Good. Let's keep going. {count} of 35.",
    "We got them. {count} secured.",
    "That's the last one. {count} of 35.",
    "I'm still here. {count} secured.",
    "Place is clear. {count} out of Vex's hands.",
    "Okay, that was scary. But we did it. {count} of 35.",
    "We're getting good at this. {count} strongholds.",
    "No more Chorus talk. {count} of 35.",
    "Clear. Restock, reload, and we go again. {count} secured.",
    "They thought they had us. They didn't. {count} of 35.",
    "Another one down. {count} strongholds ours.",
    "Captain? You okay? {count} of 35.",
    "That was close. I thought we were done. {count} secured.",
    "Next one's waiting. {count} of 35.",
    "No one left. Just us. {count} secured.",
    "That's another one for the list. {count} of 35."
  ],
  lowHealth: [
    "Captain, you're bleeding bad. Get behind something.",
    "You're hit. I can hear it. Please get down.",
    "That's too much blood. Fall back. Now.",
    "I'm not losing you. Pull back!",
    "You're hit hard. Let someone else take the next door.",
    "Captain, stay down! You're not okay.",
    "You're running on empty. Find a cache. I'll cover you.",
    "I'm still here. I can't stop the bleeding. Just hold on."
  ],
  downed: [
    "You're down. Stay with me. Someone hold E and get them up!",
    "Don't move. I'm marking you. Someone get to the Captain!",
    "You're still alive. I can see it. Hold on.",
    "Stay on the ground. Breathe. They're coming.",
    "I've got you on the scope. Hold on, Captain.",
    "Don't close your eyes. Please. Stay awake."
  ],
  revived: [
    "There you are. Get up. We're not done.",
    "I've got you. Breathe. Then get back in it.",
    "You're back. Try to keep your blood inside next time.",
    "That was too close. Move.",
    "You're up. I held the line. Mostly.",
    "Back from the edge. Let's finish this.",
    "I thought I lost you. Don't do that again.",
    "You're climbing. Take a second. Then we go."
  ],
  share: [
    "Good. Keep each other supplied.",
    "That's what a squad does. Share the weight.",
    "Supplies passed. Make them count.",
    "I saw that. Keep it up.",
    "Health and ammo. The two things nobody has enough of.",
    "Nice. Now keep moving before Vex notices the generosity."
  ],
  boss: [
    "Boss on the field. I'm marking the guards too. Do not let them flank you.",
    "Command unit confirmed. Take the head and the rest of the Chorus will stumble.",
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

// Radio story beats. Key checkpoints get a short burst of radio transmissions
// after the battle; ordinary clears stay in the HUD radio. Vex betrayed the
// nation with the Chorus Protocol: no signal, no broadcast, just a leash inside
// every citizen. The player and David refused it and must fight through the
// Chorus to reach Vex.

const REGION_BRIEFS = {
  beginning: [
    "Let's test you against these people first.",
    "Good. now let's give you a bigger test."
  ],
  farm: [
    "These people are controlled by chips planted in their brains.",
    "Ready? we are about to fight some mindless drones",
    "Let's take them on one at a time until we clear these farms."
  ],
  suburb: [
    "Let's get started.",
    "Battle time!",
    "How many are left now? oh right. {count}"
  ],
  front: [
    "Finally, open battlefields.",
    "Get ready! We're going in!",
    "Meridian is beyond this line. Everything here is meant to stop us."
  ],
  city: [
    "This is all that is left between us and the heart of the operations. Just {count} left to go.",
    "Let's show them what we've got!",
    "Nearly there, just a few more"
  ]
};

const ZONE_BRIEFS = {
  0: "Take these guys out.",
  1: "Good, you've just completed your first half of training. These guys should be a bit tougher.",
  2: "Are you ready for your first real fight?",
  10: "This fence is a maze designed to trap people trying to escape the city, I bet it was not intended that someone would try to break in.",
  22: "The last checkpoint before we arrive at the heart of operations.",
  33: "Voss's gate, we need to take him out to get the key to unlock the gate.",
  34: "The Director, Vex is waiting for us to come."
};

export function briefingFor(zone, count = null) {
  if (!zone) return "";
  let line = ZONE_BRIEFS[zone.index];
  if (!line) {
    const pool = REGION_BRIEFS[zone.region] || REGION_BRIEFS.farm;
    line = pool[zone.index % pool.length];
  }
  if (count != null) line = line.replaceAll("{count}", String(count));
  return line;
}

const BEATS = {
  1: {
    chapter: "ACT I",
    title: "HARROW COUNTY",
    lines: [
      { speaker: "DAVID", text: "Vex tricked everyone into taking a chip by telling half lies." },
      { speaker: "DIRECTOR VEX", text: "They should have read the small print! Ha!" }
    ]
  },
  2: {
    lines: [
      { speaker: "DAVID", text: "Your first real battle, and we did it!" },
      { speaker: "DIRECTOR VEX", text: "A field. You have taken a field. I have taken a nation!" }
    ]
  },
  5: {
    lines: [
      { speaker: "DAVID", text: "The chip was so trendy that people were fighting over it, and the lines there were so long, I tried to tell them, but they were not listening." }
    ]
  },
  8: {
    lines: [
      { speaker: "DIRECTOR VEX", text: "You keep climbing, Captain. Do you even remember saying no?" },
      { speaker: "DAVID", text: "Do not answer him. He is fishing for a way in." }
    ]
  },
  10: {
    chapter: "ACT II",
    title: "CEDAR'S VILL",
    lines: [
      { speaker: "DAVID", text: "The farms are behind us. Cedar's Vill has a clinic in every basement, and every one of them is his. What he does there does not come out." },
      { speaker: "DIRECTOR VEX", text: "You cannot undo them. You can only bury them. That is what you are doing, isn't it?" }
    ]
  },
  12: {
    lines: [
      { speaker: "DAVID", text: "The Chorus does not kill people. It keeps them. They do not switch off, and neither do the orders." }
    ]
  },
  15: {
    lines: [
      { speaker: "CAPTAIN VOSS", text: "Captain Voss. You are approaching my district. The Protocol makes us certain. Turn back and I will make it quick." },
      { speaker: "DAVID", text: "Voss. Vex's hand. He is not bluffing, but neither are we." }
    ]
  },
  18: {
    lines: [
      { speaker: "DAVID", text: "They poisoned the reservoir. The survivors are still compliant. Vex calls it sanitation." }
    ]
  },
  20: {
    lines: [
      { speaker: "CAPTAIN VOSS", text: "You have a good squad, Captain. I had one too. Vex took them." },
      { speaker: "DAVID", text: "He is trying to make you hesitate. Do not." }
    ]
  },
  22: {
    chapter: "ACT III",
    title: "MERIDIAN",
    lines: [
      { speaker: "DAVID", text: "Meridian. Vex's tower is on the horizon. He is the architect; the nation is the machine now. Voss holds the gate." },
      { speaker: "CAPTAIN VOSS", text: "You are not the first free Echo to come this far. You are just the loudest." }
    ]
  },
  24: {
    lines: [
      { speaker: "DAVID", text: "They are casting new armour in the foundry. For his soldiers, not for us. Vex is preparing for something." }
    ]
  },
  27: {
    lines: [
      { speaker: "DIRECTOR VEX", text: "You were the first mind I offered the Protocol, Captain. You refused. That is why you are still loud." },
      { speaker: "DAVID", text: "Whatever he is selling, do not buy it. He needs you to believe it." }
    ]
  },
  29: {
    lines: [
      { speaker: "DAVID", text: "Null Sector. No signal, no rescue. Just his orders and the people still following them. Whatever Vex says in the tower, it is a weapon." }
    ]
  },
  31: {
    lines: [
      { speaker: "DIRECTOR VEX", text: "I gave you a war you could win. Every gate, a breadcrumb. You never asked who set the table." },
      { speaker: "DAVID", text: "He fears you and the hope you have" }
    ]
  },
  33: {
    chapter: "THE INNER GATE",
    title: "VOSS'S GATE",
    lines: [
      { speaker: "CAPTAIN VOSS", text: "Kill me if you must. His orders will still be in me. Ask Vex what happens when the architect dies." },
      { speaker: "DAVID", text: "He is stalling. Do not let him inside your head. Vex is next." }
    ]
  }
};

export function debriefFor(zone) {
  if (!zone || zone.index >= 34) return null;
  return BEATS[zone.index] || null;
}

// Post-credits hook: the war ends, but the free camps have found each other.
export const EPILOGUE_LINES = [
  { speaker: "DAVID", text: "Captain. New signal. Clean channel. No Chorus handshake." },
  { speaker: "COLONEL WREN", text: "Echo Company, this is Colonel Wren. The tower is dark. The orders have stopped. If you are still free, answer." },
  { speaker: "DAVID", text: "There are others who refused. Free camps in the hills, the coast, the old mines. More than we thought." },
  { speaker: "COLONEL WREN", text: "We are gathering at the north relay. Bring everyone you can. We are going to rebuild — and the next war will not find us divided." }
];

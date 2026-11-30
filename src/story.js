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
      { speaker: "DAVID", text: "The clinics used to be at pharmacies and malls, with long lines stretching into the parking lots." },
      { speaker: "DIRECTOR VEX", text: "Ha! There is no coming back from them! Now I will make you regret trying to stop me." }
    ]
  },
  15: {
    lines: [
      { speaker: "CAPTAIN VOSS", text: "Captain Voss. You are approaching my district. The Protocol makes us certain. Turn back and I will make it quick." },
      { speaker: "DAVID", text: "Well, we'll see about that..." }
    ]
  },
  20: {
    lines: [
      { speaker: "CAPTAIN VOSS", text: "You have a good squad, Captain. I had one too. Vex took them." },
      { speaker: "DAVID", text: "He is trying to make you hesitate. Don't listen to him." }
    ]
  },
  22: {
    chapter: "ACT III",
    title: "MERIDIAN",
    lines: [
      { speaker: "DAVID", text: "Meridian. Vex's tower is on the horizon. He is the architect; the nation is the machine now. Voss holds the gate." },
      { speaker: "CAPTAIN VOSS", text: "You are not the first free person to come this far. You are just the loudest." }
    ]
  },
  24: {
    lines: [
      { speaker: "DAVID", text: "There is a receipt on the floor. It says a very high-tech armour shipment just took place. If we were here sooner, we could have intercepted it." }
    ]
  },
  27: {
    lines: [
      { speaker: "DIRECTOR VEX", text: "You were the first mind I offered the Protocol, Captain. You refused. That is why you are still loud." }
    ]
  },
  29: {
    lines: [
      { speaker: "DAVID", text: "Vex was not expecting us to come this far." }
    ]
  },
  31: {
    lines: [
      { speaker: "DIRECTOR VEX", text: "I was expecting you." },
      { speaker: "DAVID", text: "No you weren't. We received a transmission saying that they would never make it past the battlefield." },
      { speaker: "DIRECTOR VEX", text: ". . ." },
      { speaker: "DAVID", text: "Attack!" }
    ]
  },
  33: {
    chapter: "THE INNER GATE",
    title: "VOSS'S GATE",
    lines: [
      { speaker: "CAPTAIN VOSS", text: "Kill me if you must. His orders will still be in me. Ask Vex what happens when the architect dies." },
      { speaker: "DAVID", text: "He's trying to stall, take him out, and grab the keys. Let's go." }
    ]
  }
};

export function debriefFor(zone) {
  if (!zone || zone.index >= 34) return null;
  return BEATS[zone.index] || null;
}

// Post-credits hook: the war ends, but the free camps have found each other.
export const EPILOGUE_LINES = [
  { speaker: "DAVID", text: "We are receiving a transmission, one moment." },
  { speaker: "COLONEL PHILLIPS", text: "Echo Company, this is Colonel Phillips. The tower is dark. The orders have stopped. If you are still free, answer." },
  { speaker: "DAVID", text: "There are others who refused. Free camps in the hills, the coast, the old mines. More than we thought." },
  { speaker: "COLONEL PHILLIPS", text: "Are you coming? We will need all the help rebuilding that we can get." }
];

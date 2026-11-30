// Drivable warfront vehicles and static artillery. Vehicles are tied to their
// own battlefield: the driver can roam the combat zone, but the hull will not
// cross the boundary into the next area.

import * as THREE from "three";
import { ZONES } from "./zones.js";

const FRONT_REGION = "front";
const BOUNDARY_RADIUS = 120;
const ENTER_RANGE = 4.8;
const VEHICLE_COLLISION_RADIUS = 2.2;
const ARTILLERY_RANGE = 185;

const MAT = {
  apcBody: new THREE.MeshLambertMaterial({ color: 0x46523f }),
  apcArmor: new THREE.MeshLambertMaterial({ color: 0x667153 }),
  tankBody: new THREE.MeshLambertMaterial({ color: 0x4e4535 }),
  tankArmor: new THREE.MeshLambertMaterial({ color: 0x6b5a3f }),
  track: new THREE.MeshLambertMaterial({ color: 0x1b201b }),
  metal: new THREE.MeshLambertMaterial({ color: 0x747a6d }),
  dark: new THREE.MeshLambertMaterial({ color: 0x272c24 }),
  sand: new THREE.MeshLambertMaterial({ color: 0x75684a }),
  rust: new THREE.MeshLambertMaterial({ color: 0x7a4a2c }),
  glass: new THREE.MeshBasicMaterial({ color: 0xa7e8ff }),
  lamp: new THREE.MeshBasicMaterial({ color: 0xffd27a })
};

const VEHICLE_TYPES = [
  {
    id: "apc", name: "WARDEN APC", speed: 16, sprint: 23,
    body: MAT.apcBody, armor: MAT.apcArmor,
    fireDelay: 0.8, damage: 90, blast: 4.5, recoil: 0.008
  },
  {
    id: "tank", name: "BREAKER TANK", speed: 12, sprint: 18,
    body: MAT.tankBody, armor: MAT.tankArmor,
    fireDelay: 1.6, damage: 240, blast: 7, recoil: 0.018
  }
];

function box(group, material, w, h, d, x, y, z) {
  const mesh = new THREE.Mesh(new THREE.BoxGeometry(w, h, d), material);
  mesh.position.set(x, y, z);
  group.add(mesh);
  return mesh;
}

function wheel(group, material, radius, width, x, y, z) {
  const mesh = new THREE.Mesh(new THREE.CylinderGeometry(radius, radius, width, 10), material);
  mesh.rotation.z = Math.PI / 2;
  mesh.position.set(x, y, z);
  group.add(mesh);
  return mesh;
}

function barrel(group, material, length, radius, x, y, z) {
  const mesh = new THREE.Mesh(new THREE.CylinderGeometry(radius, radius * 1.08, length, 10), material);
  mesh.rotation.x = Math.PI / 2;
  mesh.position.set(x, y, z);
  group.add(mesh);
  return mesh;
}

function createVehicleModel(type) {
  const group = new THREE.Group();
  if (type.id === "apc") {
    box(group, type.body, 3.0, 0.78, 5.0, 0, 0.72, 0);
    box(group, MAT.track, 0.62, 0.62, 4.9, -1.52, 0.48, 0);
    box(group, MAT.track, 0.62, 0.62, 4.9, 1.52, 0.48, 0);
    for (const z of [-1.65, 1.65]) {
      wheel(group, MAT.dark, 0.42, 0.28, -1.55, 0.48, z);
      wheel(group, MAT.dark, 0.42, 0.28, 1.55, 0.48, z);
    }
    box(group, type.armor, 2.6, 0.82, 1.7, 0, 1.45, -0.75);
    box(group, MAT.glass, 2.1, 0.34, 0.08, 0, 1.52, -1.62);
    box(group, type.armor, 1.5, 0.55, 1.5, 0, 1.88, 0.55);
    barrel(group, MAT.metal, 2.4, 0.1, 0, 1.9, -0.9);
    box(group, MAT.lamp, 0.3, 0.16, 0.08, -1.02, 0.82, -2.52);
    box(group, MAT.lamp, 0.3, 0.16, 0.08, 1.02, 0.82, -2.52);
    box(group, MAT.rust, 0.7, 0.52, 0.9, 0, 1.12, 1.95);
  } else {
    box(group, type.body, 3.4, 0.82, 5.2, 0, 0.74, 0);
    box(group, MAT.track, 0.72, 0.86, 5.2, -1.65, 0.54, 0);
    box(group, MAT.track, 0.72, 0.86, 5.2, 1.65, 0.54, 0);
    for (const z of [-1.9, 0, 1.9]) {
      wheel(group, MAT.dark, 0.38, 0.24, -1.68, 0.42, z);
      wheel(group, MAT.dark, 0.38, 0.24, 1.68, 0.42, z);
    }
    box(group, type.armor, 2.2, 0.78, 2.3, 0, 1.5, 0.35);
    barrel(group, MAT.metal, 4.1, 0.14, 0, 1.62, -2.0);
    box(group, MAT.dark, 0.7, 0.25, 0.7, 0.35, 1.95, 0.55);
    box(group, MAT.rust, 2.8, 0.45, 0.7, 0, 0.98, 2.25);
    const antenna = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 1.5, 6), MAT.metal);
    antenna.position.set(-1.0, 2.15, 1.25);
    group.add(antenna);
  }
  const muzzle = new THREE.Object3D();
  muzzle.position.set(0, type.id === "apc" ? 1.9 : 1.62, type.id === "apc" ? -2.1 : -4.05);
  group.add(muzzle);
  return { group, muzzle };
}

function createArtilleryModel() {
  const group = new THREE.Group();
  box(group, MAT.rust, 2.8, 0.5, 3.2, 0, 0.36, 0);
  wheel(group, MAT.dark, 0.52, 0.34, -1.55, 0.56, 0.45);
  wheel(group, MAT.dark, 0.52, 0.34, 1.55, 0.56, 0.45);
  box(group, MAT.sand, 1.5, 0.72, 2.3, 0, 0.88, 0.1);
  box(group, MAT.metal, 2.7, 1.05, 0.28, 0, 1.22, -0.72);
  barrel(group, MAT.dark, 4.2, 0.2, 0, 1.46, -2.15);
  const muzzle = new THREE.Object3D();
  muzzle.position.set(0, 1.46, -4.28);
  group.add(muzzle);
  for (const [x, z] of [[-1.8, 1.4], [1.8, 1.4], [-1.6, -1.1], [1.6, -1.1]]) {
    box(group, MAT.sand, 0.8, 0.5, 0.5, x, 0.26, z);
  }
  return { group, muzzle };
}

export class VehicleManager {
  constructor({ scene, world, player, enemies, hud, audio, effects, safeSpawn }) {
    this.scene = scene;
    this.world = world;
    this.player = player;
    this.enemies = enemies;
    this.hud = hud;
    this.audio = audio;
    this.effects = effects;
    this.safeSpawn = safeSpawn;
    this.vehicles = [];
    this.artillery = [];
    this.driving = null;
    this.cooldown = 0;
    this.fireCooldown = 0;
    this.prevFire = false;
    this.lastBoundaryWarning = 0;
    this.time = 0;
    this.spawn();
  }

  spawn() {
    for (const zone of ZONES) {
      if (zone.region !== FRONT_REGION) continue;
      this.spawnVehicle(zone, 0, 0.45, -12);
      this.spawnVehicle(zone, 1, 3.45, -8);
      this.spawnArtillery(zone, 0, 1.9, -4);
      this.spawnArtillery(zone, 1, 5.15, 0);
    }
  }

  findSpot(zone, angle, offset, clearance = 2.6) {
    for (let attempt = 0; attempt < 14; attempt++) {
      const a = angle + attempt * 0.9;
      const pos = this.world.spawnPointFor(zone, a, offset + attempt * 4, true);
      if (this.world.collidesBox(pos.x, pos.y + 0.5, pos.z, clearance, 2.2)) continue;
      let clear = true;
      for (const other of [...this.vehicles, ...this.artillery]) {
        if (Math.hypot(other.pos.x - pos.x, other.pos.z - pos.z) < 8) { clear = false; break; }
      }
      if (clear) return pos;
    }
    return this.world.spawnPointFor(zone, angle, offset, true);
  }

  spawnVehicle(zone, index, angle, offset) {
    const type = VEHICLE_TYPES[index % VEHICLE_TYPES.length];
    const pos = this.findSpot(zone, angle, offset, 4.5);
    const { group, muzzle } = createVehicleModel(type);
    group.position.copy(pos);
    group.rotation.y = Math.atan2(-(zone.x - pos.x), -(zone.z - pos.z));
    this.scene.add(group);
    const vehicle = {
      type, zone, pos: pos.clone(), group, muzzle,
      yaw: group.rotation.y, occupied: false
    };
    this.vehicles.push(vehicle);
  }

  spawnArtillery(zone, index, angle, offset) {
    const pos = this.findSpot(zone, angle, offset, 2.4);
    const { group, muzzle } = createArtilleryModel();
    const next = ZONES[Math.min(ZONES.length - 1, zone.index + 1)] || zone;
    group.position.copy(pos);
    group.rotation.y = Math.atan2(-(next.x - pos.x), -(next.z - pos.z));
    this.scene.add(group);
    this.artillery.push({
      zone, pos: pos.clone(), group, muzzle,
      timer: 2 + Math.random() * 6
    });
  }

  nearestVehicle() {
    const p = this.player.pos;
    let best = null, bd = ENTER_RANGE;
    for (const v of this.vehicles) {
      if (v.occupied) continue;
      const d = Math.hypot(v.pos.x - p.x, v.pos.z - p.z);
      if (d < bd) { bd = d; best = v; }
    }
    return best;
  }

  getPrompt() {
    if (this.driving) return "LMB FIRE // E EXIT VEHICLE";
    const vehicle = this.nearestVehicle();
    return vehicle ? `E DRIVE ${vehicle.type.name}` : null;
  }

  tryInteract() {
    if (this.driving) {
      this.exit();
      return true;
    }
    if (this.cooldown > 0) return false;
    const vehicle = this.nearestVehicle();
    if (!vehicle) return false;
    this.enter(vehicle);
    return true;
  }

  enter(vehicle) {
    if (this.driving) return;
    this.driving = vehicle;
    vehicle.occupied = true;
    vehicle.yaw = this.player.yaw;
    vehicle.group.rotation.y = vehicle.yaw;
    this.player.pos.set(vehicle.pos.x, vehicle.pos.y + 1.0, vehicle.pos.z);
    this.player.vel.set(0, 0, 0);
    this.player.grounded = true;
    this.player.weapons.root.visible = false;
    this.player.shake = 0;
    this.player.recoil = 0;
    this.player.updateCamera(0);
    this.cooldown = 0.55;
    this.fireCooldown = 0;
    this.prevFire = true;
    this.hud.toast("VEHICLE ACQUIRED", `${vehicle.type.name} // WASD DRIVE // LMB FIRE // E EXIT`, "green");
    this.audio.ui();
  }

  exit(forced = false) {
    const vehicle = this.driving;
    if (!vehicle) return;
    vehicle.occupied = false;
    vehicle.pos.y = this.world.surfaceY(vehicle.pos.x, vehicle.pos.z) + 0.02;
    vehicle.group.position.copy(vehicle.pos);
    const yaw = this.player.yaw;
    const spot = this.safeSpawn(
      vehicle.pos.x + Math.cos(yaw) * 3.8,
      vehicle.pos.z - Math.sin(yaw) * 3.8
    );
    this.player.pos.set(spot.x, spot.y, spot.z);
    this.player.vel.set(0, 0, 0);
    this.player.grounded = this.player.supported();
    this.player.weapons.root.visible = true;
    this.player.shake = 0;
    this.player.recoil = 0;
    this.player.updateCamera(0);
    this.driving = null;
    this.cooldown = 0.5;
    this.prevFire = false;
    if (!forced) {
      this.hud.toast("VEHICLE SECURED", "BATTLEFIELD LOCK RELEASED", "amber");
      this.audio.ui();
    }
  }

  forceExit() {
    this.exit(true);
  }

  warnBoundary() {
    const now = performance.now();
    if (now - this.lastBoundaryWarning < 3200) return;
    this.lastBoundaryWarning = now;
    this.hud.toast("BATTLEFIELD BOUNDARY", "VEHICLES STAY IN THE COMBAT ZONE", "red");
  }

  update(dt, input) {
    this.time += dt;
    this.cooldown = Math.max(0, this.cooldown - dt);
    this.fireCooldown = Math.max(0, this.fireCooldown - dt);
    if (this.driving) {
      const v = this.driving;
      v.yaw = this.player.yaw;
      v.group.rotation.y = v.yaw;
      const forward = (input.forward ? 1 : 0) - (input.back ? 1 : 0);
      const strafe = (input.right ? 1 : 0) - (input.left ? 1 : 0);
      if (forward || strafe) {
        const speed = input.sprint ? v.type.sprint : v.type.speed;
        let mx = -Math.sin(v.yaw) * forward + Math.cos(v.yaw) * strafe;
        let mz = -Math.cos(v.yaw) * forward - Math.sin(v.yaw) * strafe;
        const len = Math.hypot(mx, mz) || 1;
        mx /= len;
        mz /= len;
        const nx = v.pos.x + mx * speed * dt;
        const nz = v.pos.z + mz * speed * dt;
        const y = this.world.surfaceY(nx, nz) + 0.02;
        const outside = Math.hypot(nx - v.zone.x, nz - v.zone.z) > BOUNDARY_RADIUS;
        const hitsVehicle = [...this.vehicles, ...this.artillery].some(o =>
          o !== v && Math.hypot(nx - o.pos.x, nz - o.pos.z) < 3.4
        );
        const blocked = hitsVehicle ||
          Math.abs(y - v.pos.y) > 1.5 ||
          this.world.collidesBox(nx, y + 0.5, nz, VEHICLE_COLLISION_RADIUS, 2.3);
        if (outside) this.warnBoundary();
        else if (!blocked) v.pos.set(nx, y, nz);
      }
      v.group.position.copy(v.pos);
      this.player.pos.set(v.pos.x, v.pos.y + 1.0, v.pos.z);
      this.player.vel.set(0, 0, 0);
      this.player.grounded = true;
      const trigger = !!input.fire;
      if (trigger && !this.prevFire && this.fireCooldown <= 0) this.fireCannon();
      this.prevFire = trigger;
      return;
    }

    // Keep the player out of parked hulls and gun carriages.
    for (const v of this.vehicles) {
      if (v.occupied) continue;
      const dx = this.player.pos.x - v.pos.x;
      const dz = this.player.pos.z - v.pos.z;
      const d = Math.hypot(dx, dz);
      if (d > 0.001 && d < 2.15) {
        const push = 2.15 - d;
        this.player.pos.x += (dx / d) * push;
        this.player.pos.z += (dz / d) * push;
      }
    }
    for (const a of this.artillery) {
      const dx = this.player.pos.x - a.pos.x;
      const dz = this.player.pos.z - a.pos.z;
      const d = Math.hypot(dx, dz);
      if (d > 0.001 && d < 1.9) {
        const push = 1.9 - d;
        this.player.pos.x += (dx / d) * push;
        this.player.pos.z += (dz / d) * push;
      }
    }

    this.updateArtillery(dt);
  }

  fireCannon() {
    const v = this.driving;
    if (!v) return;
    this.fireCooldown = v.type.fireDelay;
    const camera = this.player.camera;
    const origin = new THREE.Vector3();
    camera.getWorldPosition(origin);
    const dir = new THREE.Vector3();
    camera.getWorldDirection(dir);
    const wall = this.world.raycast(origin, dir, 220);
    const maxDist = wall ? wall.dist : 220;
    const hits = this.enemies.raycast(origin, dir, maxDist);
    const impact = hits.length
      ? hits[0].point
      : wall
        ? wall.point
        : origin.clone().addScaledVector(dir, 220);
    const muzzle = new THREE.Vector3();
    v.muzzle.getWorldPosition(muzzle);
    this.effects.tracer(muzzle, impact, 0xffd27a, 0.16, 2);
    this.effects.muzzle(muzzle, 0xffd27a, 1.8);
    this.effects.explosion(impact, v.type.blast > 5 ? 1.7 : 1.2);
    this.audio.explosion();
    let kills = 0;
    for (const e of this.enemies.enemies) {
      if (e.dead || e.removed) continue;
      const d = e.pos.distanceTo(impact);
      if (d > v.type.blast + 1) continue;
      const falloff = Math.max(0.35, 1 - d / (v.type.blast * 1.6));
      if (this.enemies.damage(e, v.type.damage * falloff, { explosion: true, source: "vehicle" })) kills++;
    }
    this.hud.hitmarker(kills > 0, false);
    this.player.addRecoil(v.type.recoil);
    this.player.shake = Math.min(this.player.shake, 0.06);
  }

  updateArtillery(dt) {
    for (const a of this.artillery) {
      const state = this.enemies.states[a.zone.index];
      if (!state || !state.active || state.cleared) continue;
      if (Math.hypot(this.player.pos.x - a.pos.x, this.player.pos.z - a.pos.z) > ARTILLERY_RANGE) continue;
      a.timer -= dt;
      if (a.timer > 0) continue;
      a.timer = 6 + Math.random() * 8;
      const muzzle = new THREE.Vector3();
      a.muzzle.getWorldPosition(muzzle);
      const forward = new THREE.Vector3(0, 0, -1).applyAxisAngle(new THREE.Vector3(0, 1, 0), a.group.rotation.y);
      const target = muzzle.clone().addScaledVector(forward, 85);
      target.y += 14 + Math.random() * 8;
      this.effects.muzzle(muzzle, 0xffd27a, 2.4);
      this.effects.tracer(muzzle, target, 0xffd27a, 0.2, 2);
      setTimeout(() => {
        this.effects.explosion(target, 1.3);
        this.audio.explosion();
      }, 420);
    }
  }
}

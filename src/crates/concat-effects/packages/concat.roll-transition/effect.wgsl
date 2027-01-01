// SPDX-License-Identifier: AGPL-3.0-or-later

// Roll: the incoming shot rolls in from the right, rotating around its
// centre as it crosses, and comes to rest upright over the last shot.
fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let p = clamp(progress, 0.0, 1.0);
    let t = p * p * (3.0 - 2.0 * p);
    let centre = vec2<f32>(1.5 - t, 0.5);
    let angle = (1.0 - t) * 3.14159265;
    let d = uv - centre;
    let c = cos(angle);
    let s = sin(angle);
    let local = vec2<f32>(d.x * c - d.y * s, d.x * s + d.y * c) + vec2<f32>(0.5);
    if (all(local >= vec2<f32>(0.0)) && all(local <= vec2<f32>(1.0))) {
        return to_at(local);
    }
    return from_at(uv);
}

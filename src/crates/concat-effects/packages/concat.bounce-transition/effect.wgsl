// SPDX-License-Identifier: AGPL-3.0-or-later

// Bounce: the incoming shot falls from the top of the frame and settles
// with two small bounces, the way short-form editors land a new scene.
fn bounce_out(p: f32) -> f32 {
    let t = clamp(p, 0.0, 1.0);
    if (t < 0.5) { return 4.0 * t * t * t; }
    let q = 1.0 - t;
    return 1.0 - 4.0 * q * q * q;
}
fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let t = bounce_out(progress);
    let card = vec2<f32>(uv.x, uv.y + (1.0 - t));
    if (all(card >= vec2<f32>(0.0)) && all(card <= vec2<f32>(1.0))) {
        return to_at(card);
    }
    return from_at(uv);
}

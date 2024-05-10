# Animationen
Arten der vom Spieler-Charakter abspielbaren Animationen.

## Spritesheet
- Benutzte Bild Dimension: 2688x1920
- Anzahl einzelner Sprites: 56x20
- Größe eines Sprites: 48x96

## Abspielen einer animation im Script
```gdscript
player_animations.play(name: StringName)
```

## Idle
Eine einfache animation die ohne Benutzereingabe abgespielt wird.
Richtung wird an der zuletzt gelaufenen Richtung ausgemacht.

| idle_right | idle_back | idle_left | idle_front |
|------------|-----------|-----------|------------|
| ![Idle right](pics/Premade_Character_48x48_12_idle_right.gif) | ![Idle back](pics/Premade_Character_48x48_12_idle_front.gif) | ![Idle left](pics/Premade_Character_48x48_12_idle_left.gif) | ![Idle front](pics/Premade_Character_48x48_12_idle_back.gif) |

## Run
Eine einfache animation die bei Benutzereingabe(Movement) abgespielt wird.
Je nach lauf Richtung wird die passende animation gewählt.

run_right
run_back
run_left
run_front

![Run right](pics/Premade_Character_48x48_12_run_right.gif)
![Run back](pics/Premade_Character_48x48_12_run_front.gif)
![Run left](pics/Premade_Character_48x48_12_run_left.gif)
![Run front](pics/Premade_Character_48x48_12_run_back.gif)

## Sit

sit_right
sit_left
sit2_right
sit2_left

![Sit right](pics/Premade_Character_48x48_12_sit_left.gif)
![Sit left](pics/Premade_Character_48x48_12_sit_right.gif)
![Sit2 right](pics/Premade_Character_48x48_12_sit2_left.gif)
![Sit2 left](pics/Premade_Character_48x48_12_sit2_right.gif)

## Smartphone

smartphone_out
smartphone_in
smartphone_loop

![Smartphone](pics/Premade_Character_48x48_12_smartphone.gif)

## Book

book

![Book](pics/Premade_Character_48x48_12_book.gif)

## Climb(Push cart)

climb_right
climb_back
climb_left
climb_front

![Climb right](pics/Premade_Character_48x48_12_climb_right.gif)
![Climb back](pics/Premade_Character_48x48_12_climb_front.gif)
![Climb left](pics/Premade_Character_48x48_12_climb_left.gif)
![Climb front](pics/Premade_Character_48x48_12_climb_back.gif)

## Pick up

pickup_right
pickup_back
pickup_left
pickup_front

![Pickup right](pics/Premade_Character_48x48_12_pickup_right.gif)
![Pickup back](pics/Premade_Character_48x48_12_pickup_front.gif)
![Pickup left](pics/Premade_Character_48x48_12_pickup_left.gif)
![Pickup front](pics/Premade_Character_48x48_12_pickup_back.gif)

## Place/Gift

place_right
place_back
place_left
place_front

![Place right](pics/Premade_Character_48x48_12_place_right.gif)
![Place back](pics/Premade_Character_48x48_12_place_back.gif)
![Place left](pics/Premade_Character_48x48_12_place_left.gif)
![Place front](pics/Premade_Character_48x48_12_place_front.gif)

## Lift

lift_right
lift_back
lift_left
lift_front

![Lift right](pics/Premade_Character_48x48_12_lift_right.gif)
![Lift back](pics/Premade_Character_48x48_12_lift_back.gif)
![Lift left](pics/Premade_Character_48x48_12_lift_left.gif)
![Lift front](pics/Premade_Character_48x48_12_lift_front.gif)

## Throw

throw_right
throw_back
throw_left
throw_front

![Throw right](pics/Premade_Character_48x48_12_throw_right.gif)
![Throw back](pics/Premade_Character_48x48_12_throw_back.gif)
![Throw left](pics/Premade_Character_48x48_12_throw_left.gif)
![Throw front](pics/Premade_Character_48x48_12_throw_front.gif)

## Hit

hit_right
hit_back
hit_left
hit_front

![Hit right](pics/Premade_Character_48x48_12_hit_right.gif)
![Hit back](pics/Premade_Character_48x48_12_hit_back.gif)
![Hit left](pics/Premade_Character_48x48_12_hit_left.gif)
![Hit front](pics/Premade_Character_48x48_12_hit_front.gif)

## Punch

punch_right
punch_back
punch_left
punch_front

![Punch right](pics/Premade_Character_48x48_12_punch_right.gif)
![Punch back](pics/Premade_Character_48x48_12_punch_back.gif)
![Punch left](pics/Premade_Character_48x48_12_punch_left.gif)
![Punch front](pics/Premade_Character_48x48_12_punch_front.gif)

## Stab

stab_right
stab_back
stab_left
stab_front

![Stab right](pics/Premade_Character_48x48_12_stab_right.gif)
![Stab back](pics/Premade_Character_48x48_12_stab_back.gif)
![Stab left](pics/Premade_Character_48x48_12_stab_left.gif)
![Stab front](pics/Premade_Character_48x48_12_stab_front.gif)

## Grab Gun

grabgun_right
grabgun_back
grabgun_left
grabgun_front

![Grab Gun right](pics/Premade_Character_48x48_12_grabgun_right.gif)
![Grab Gun back](pics/Premade_Character_48x48_12_grabgun_back.gif)
![Grab Gun left](pics/Premade_Character_48x48_12_grabgun_left.gif)
![Grab Gun front](pics/Premade_Character_48x48_12_grabgun_front.gif)

## Idle Gun

idlegun_right
idlegun_back
idlegun_left
idlegun_front

![Idle Gun right](pics/Premade_Character_48x48_12_idlegun_right.gif)
![Idle Gun back](pics/Premade_Character_48x48_12_idlegun_back.gif)
![Idle Gun left](pics/Premade_Character_48x48_12_idlegun_left.gif)
![Idle Gun front](pics/Premade_Character_48x48_12_idlegun_front.gif)

## Shoot

shoot_right
shoot_back
shoot_left
shoot_front

![Shoot right](pics/Premade_Character_48x48_12_shoot_right.gif)
![Shoot back](pics/Premade_Character_48x48_12_shoot_back.gif)
![Shoot left](pics/Premade_Character_48x48_12_shoot_left.gif)
![Shoot front](pics/Premade_Character_48x48_12_shoot_front.gif)


## Hurt

hurt_right
hurt_back
hurt_left
hurt_front

![Hurt right](pics/Premade_Character_48x48_12_hurt_right.gif)
![Hurt back](pics/Premade_Character_48x48_12_hurt_back.gif)
![Hurt left](pics/Premade_Character_48x48_12_hurt_left.gif)
![Hurt front](pics/Premade_Character_48x48_12_hurt_front.gif)

# Bubble Pop - Remake

> This is a remake of **Bubble Pop** in ***Godot***. The point is to see how much we achieve in *21 hours* and how complex we can make systems for a *POC*. Here's the per hour journal.

## First hour

I installed **Godot 4.6.1** quite quickly. I imported the textures, which I had to change a settings in the project rendering section to switch the texture default filter from *linear* to *nearest.*

I then created a *gym* with the background as a sprite. I realised I needed an *infinite background*, so I needed to find a way to repeat it. Gladly, `Parallax2D` was the tool to use. Though I didn't have a way to test it so I decided to move on.

I created my *player* scene. At this point, I chose to go with the *composition* layer. The `CharacterBody2D` would be the *orchestrator* of all the *components* I'll attach to it. I created the `Input2DComponent` to listen to *inputs* and the `Movement2DComponent` to calculate *speed* and *direction*. I reference both in the *player's* script and update the input component and pass its *movement* *input* *vector* as direction to the movement component to then *move* the *player*.

After that, I put the player in the gym, and added a *camera* to test the *infinite background*. Sadly, it wasn't working. I looked at Godot's documentation and managed to make it work. I had to *retouch* the background texture externally though for *repetition* *pattern* *not* *matching* and *missing* *pixels*. I also set the *position* *smoothing* on the camera, but it did a *weird* *blurry* *effect* that I fixed by setting its *process* *callback* as *physics* instead of *idle*. I'm assuming since I'm moving the character in the `physics_process` it needs to sync in the same frame.

![[Pasted image 20260605011622.png]]


## Second hour

I tried replicating the *movement* from *source code*. I *wasn't able* to, since it introduce *jitters* at idle.
Then I moved on to the *bullet* and *shooting mechanic*. I went with composition again, and created a simple *bullet scene* as `CharacterBody2D` and attached a `Movement2DComponent`. Then I created a new `Shooter2DComponent` to attach to the *player*.

I leveraged the *shooting input detection* in `Input2DComponent` to call the shoot method in the new shooter component at the right time. I have *trouble* with the *bullet instantiation* because when the bullet moves, the player follows as if they were sharing the same movement component or direction?

I *found the issue*. Since its a `CharacterBody2D` it pushes the player. It needs to be an `Area2D`.
I changed it, and I changed the `Movement2DComponent` to manage any other `Node2D` by *changing* their *position* instead of *velocity*.

![[Pasted image 20260609014910.png]]


## Third hour

Health System.


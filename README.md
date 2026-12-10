# Found Footage

Name: Fionn Brien

Student Number: C23353086

Class Group: TU856

Video: 

[![YouTube](http://img.youtube.com/vi/W3vFVPRF3PE/0.jpg)](https://www.youtube.com/watch?v=W3vFVPRF3PE)


# Description of the project
Found Footage is an XR application developed in Godot for OpenXR systems, primarily the Meta Quest 3. The aim of the game is to teach users about films in an XR environment with hand tracking and passthrough. 

It uses XR to allow users to pick up representations of dvds and displays information and images regarding that film in 360 degrees around the user. The app also features a multiple choice quiz with a pool of questions that will help users to retain what they've learned through playing.

# Instructions for use
This app is controlled using hand tracking adapted from the Godó Hands project that was shown to us in class.

1. On lauch, the user is presented with the main menu. This consists of the title and a button for the quiz mode of the game and the learning mode of the game. The user can press these buttons with their index finger.

![img1](images/demo2.jpg)

2. If the user presses the "Learn" button, they will be brought to the learning scene of the game. They will be presented with a "Menu" button that returns them to the Main Menu and a Bookcase. The Bookcase contains 15 DVDs with titles and covers.

![img2](images/demo14.jpg)


3. Users can pick up a DVD of their choice usising their index finger, which will attach the dvd to their hand.

![img3](images/demo9.jpg)

4. Holding a DVD will take the user to a scene where text and images related to the film they picked up will be displayed around them in a circle.


![img4](images/demo10.jpg)


5. When ready to leave, the user can do a thumbs up gesture with the hand that holds the book to return it to the shelf.

![img6](images/demo12.jpg)


6. If the user presses the "Quiz" button, they will be taken to the quiz scene. They are presented with a button to start the quiz.

![img7](images/demo15.jpg)


7. A series of 10 Questions out of a pool of 15 will be given to the user with A, B, C and D answers. They must try to select 10 correct answers.

![img8](images/demo16.jpg)


8. After the user finishes the 10th question, they are returned to the main quiz scene and their highscore on the quiz is displayed.

![img9](images/demo18.jpg)


# How it works
The base of this project was the Godó Hands project by Bryan Duggan. This game prominently uses adapated versions of the XR Hands and HoloButtons, as well as an altered main scene from that project. A great headstart for interactions in XR.

The 3 main scenes of this project are the main menu, the learning mode and the quiz mode. To swap between these scenes, I took the HoloButton from Godó Hands and modified it. I added code to load a new scene and free the current one into its onAreaEntered function and gave each button metadata that stored the scene that it should send you to as a string.

The learning scene displays dvds in a bookcase and information around the user based on a dvd they have picked up. I looked at the tower and wall scenes of the Tank Game case study in the XR26 repo to see how you could instantiate and place scenes in a circle and in a 2D array in Godot. To allow the user to pick up a dvd, I added a script to the hands provided by Godó Hands that would make a dvd that entered the area of the index finger's collision shape a child of the hand, like we did in the lab where we implemented the gun from Tank Game into XR. I also modified the handPoseDetector script to remove a dvd from the user's hand when they do a ThumbsUp gesture. Did this so the user wouldn't have to hold on to the book for a prolonged period.The DVDs are pickables from XR Tools that have an accurate box mesh and collision shape to standard dvd boxes, a Sprite3D for the Cover and a Lable3D for the spine. Data is read from a setup json and assigned to one dvd when it is instantiated. Movies were selected from some classics, some personal favourites and some more obscure films, so everyone has something to gain from this app hopefully. My Bookcase is a CSGBox with subtracting CSGBoxes inside it to make the shelves. Information is displayed around the user with 2π  divided by the number of elements to be displayed. 

The Quiz mode scene calls a number of Question scenes based on what its max variable is set at, 10 by default. It has a list of 15 questions in json, one for each dvd. Using string operations, this list is copied, shuffled and spliced to 10 questions so each Quiz attempt isn't in the same order with the same questions. Question scenes will load new question scenes until 10 questions have been answered, which will lead the user back to the base quiz scene. The Quiz script is set to be autoloaded so the user's highscore in the quiz will persist as long as the app is running. The questions use a separate modification of the HoloButton that conatains metadata of either A,B,C or D to represent the 4 choices presented to the user.I tried to create answers based on the [this source](https://researchschool.org.uk/durrington/news/how-effective-is-multiple-choice-quizzing-a-very-effective-b-effective-c-ineffective) to help users deduce the answers. I provided answers that they could rule out using logic, i.e. Zendaya, who wasn't even born yet, for the protagonist of Alien, alongside more competetive ones i.e. actresses that are around the same age/from the same era as Sigourney Weaver. This forces users to recall what they've learned to reason why an answer must be correct or incorrect.

Audio is a scene I created that is autoloaded by the app. It handles the sound effects for the game. The 3 sound effects were created by me using my mouth. Each gets its own AudioStreamPlayer that can be called in any other part of the code to play that sound effect. I use an explosion sound effect to let the user know they have successfully dropped a dvd. I used a buzzer and bell noise to indicate to the player that their answer for the quiz was incorrect or correct respectfully.

# List of classes/assets in the project

| Class/asset | Source |
|-----------|-----------|
| hands/audio.gd | Self written |
| hands/audio.tscn | Self written |
| hands/bookcase.gd | Self written |
| hands/bookcase.tscn | Self written |
| hands/button.gd | From [Godó Hands](https://github.com/skooter500/hands) |
| hands/button.tscn | From [Godó Hands](https://github.com/skooter500/hands)) |
| hands/button_quiz.gd | Modified from [Godó Hands](https://github.com/skooter500/hands) |
| hands/dvd.gd | Self written |
| hands/dvd.tscn | Self written |
| hands/found_footage.gd | Self written |
| hands/godó_hands.tscn | From [Godó Hands](https://github.com/skooter500/hands) |
| hands/godot_dude.tscn | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| hands/hand.gd | Modified from [Godó Hands](https://github.com/skooter500/hands) |
| hands/highscore.gd | Self Written |
| hands/label.tscn| Unused, from[Godó Hands](https://github.com/skooter500/hands) |
| hands/learning.tscn | Self written |
| hands/menu.tscn | Self written |
| hands/movie_display.tscn | Self written |
| hands/movie_display.gd | Self written |
| hands/question.gd | Self written |
| hands/question.tscn | Self written |
| hands/recieve_signals.gd | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| hands/right_hand.gd | Self written |
| hands/root.tscn| Modified from [Godó Hands](https://github.com/skooter500/hands) |
| hands/tip.tscn | From [Godó Hands](https://github.com/skooter500/hands) |
| hands/xr_camera_3d.gd | From [Godó Hands](https://github.com/skooter500/hands) |
| assets/dvd/covers____1.jpg - ___3.jpg | From Google Images |
| assets/movie-recorder-svgrepo-com.svg | From [SVG Repo](https://www.svgrepo.com/svg/522195/movie-recorder) |
| assets/wood.gdshader | From [Godot Shaders](https://godotshaders.com/shader/procedural-grain-wood-shader/) |
| fonts/Barlow-Black.ttf (Bold,Italic)| From [Font2U](https://fonts2u.com/barlow-black.font) |
| assets/boom_sfx.mp3 | Self made |
| assets/buzz_sfx.mp3 | Self made |
| assets/ding_sfx.mp3 | Self made |

All remaining unspecified assets can be assumed to be from [Godó Hands](https://github.com/skooter500/hands)

# References
* [XR26 Repo](https://github.com/skooter500/xr26) - Tank Game in particular
* [Godó Hands](https://github.com/skooter500/hands)
* [Godot XR docs](https://godotvr.github.io/godot_openxr_vendors/)
* [Open XR Vendors Plugin](https://github.com/skooter500/hands)
* [Godot XR Tools](https://godotvr.github.io/godot-xr-tools/)
* [Source on how Multi Choice Quizzes help in retaining information](https://researchschool.org.uk/durrington/news/how-effective-is-multiple-choice-quizzing-a-very-effective-b-effective-c-ineffective)
* [Wikipedia](https://www.wikipedia.org/)
* [Wood Shader I used for Bookcase](https://godotshaders.com/shader/procedural-grain-wood-shader/)
* [App Icon](https://www.svgrepo.com/svg/522195/movie-recorder)
* [The Bookcase in my room I took inspriation from](https://www.ikea.com/ie/en/p/billy-bookcase-oak-effect-90477385/#content)
* [Godot Tutorial](https://www.youtube.com/@Brackeys)
* [Claude](https://claude.ai/login) Prompt: "Could you add a newline \n after every 10th word in the text1 and text2 keys of each element of this JSON array?" Used Claude to format my text strings properly because they were very long and there was about 30 of them.

# What I am most proud of in the assignment
I'm really proud of how the learning mode of my XR game turned out. The idea of information about a dvd popping up all around a user when they pick one up came into my head when we were discussing the project in class and were shown some examples of projects from past years. I'm a big fan of films and I have a bit of a physical media collection, I think I've made a fun XR replica of that experience. I love the model of the Bookcase I made myself using CSGBoxes. I'm proud that I was able to get a version of it completed in the span of this semester. One regret I have is that I wasn't able to incorporate video clips in with the text and images. I ran into issues with github upload limits for downloaded videos and an extension I found for youtube links, so I had to drop it to focus on getting the project functional in time. If I were to return to the project in the future, which I probably will, I had a lot of fun, thats something I would address. I'd also think theres a possibility to expand the project into displaying info of real dvds in XR, using computer vision to read the titles.

# What I learned
I would say the main thing I learned working on the project was how to manage and swap between scenes in Godot. I created my own function to load a given scene and free the current scene.

Using the Tank Game example as a reference, I discovered how to instantiate multiple copies of scenes within a scene, these being the DVDs in the Bookcase. I had to write my own code to give each of these DVDs their own attributes, such as title and the paths to the images that are to be displayed when a user picks up a DVD.

I also had to examine how the HoloButton and left/right hand from the Godó Hands project worked in order to adapt them to work for use in my game. I attached metadata to the buttons and added new code into the button.gd script so they could be used to swap players between scenes.

# Proposal submitted earlier can go here:

Project Idea: My idea is an XR app called Found Footage. This app will be a tool to teach users about movies. This will be achieved through an exploration scene and a quiz scene. The exploration scene will present the user with a hologram of a bookcase containing DVD cases (eg 3 shelves of 5-10 dvds). The user will learn from a tutorial that they can pick up these dvds with their hands and gesture to open them. When opened, information about the specific film will be displayed in a circle around the user eg text that is scrollable with sliders, images, YouTube clips, Film OST, holograms (the baby from Eraserhead for Eraserhead). The aim is to get the user to learn by playing around at their own pace. The quiz scene will present the user with a multiple choice quiz to reienforce what they learned from the dvds. It will have a pool of questions with an appropriate amount for each film. Films will be taken from personal favourites and ones with a general consensus. I would implement a multiplayer player vs player quiz mode as a stretch goal if I have time for it.

Technology: I will make use of Godót Hands as a base to work off of. I will use Blender for models that are too complicated to create in Godot. OpenXR Vendor Tools and Godot XR Tools are essential for any XR project. I will find a suitable SFX kit in the asset store and will create bespoke SFX myself when needed. Will find a networking library in the asset store if I do implement multiplayer. 

Team: Fionn Brien

## This is how to markdown text:

This is *emphasis*

This is a bulleted list

- Item
- Item

This is a numbered list

1. Item
1. Item

This is a [hyperlink](http://bryanduggan.org)

# Headings
## Headings
#### Headings
##### Headings

This is code:

```Java
public void render()
{
	ui.noFill();
	ui.stroke(255);
	ui.rect(x, y, width, height);
	ui.textAlign(PApplet.CENTER, PApplet.CENTER);
	ui.text(text, x + width * 0.5f, y + height * 0.5f);
}
```

So is this without specifying the language:

```
public void render()
{
	ui.noFill();
	ui.stroke(255);
	ui.rect(x, y, width, height);
	ui.textAlign(PApplet.CENTER, PApplet.CENTER);
	ui.text(text, x + width * 0.5f, y + height * 0.5f);
}
```

This is an image using a relative URL:

![An image](images/p8.png)

This is an image using an absolute URL:

![A different image](https://bryanduggandotorg.files.wordpress.com/2019/02/infinite-forms-00045.png?w=595&h=&zoom=2)

This is a youtube video:

[![YouTube](http://img.youtube.com/vi/J2kHSSFA4NU/0.jpg)](https://www.youtube.com/watch?v=J2kHSSFA4NU)

This is a table:

| Heading 1 | Heading 2 |
|-----------|-----------|
|Some stuff | Some more stuff in this column |
|Some stuff | Some more stuff in this column |
|Some stuff | Some more stuff in this column |
|Some stuff | Some more stuff in this column |

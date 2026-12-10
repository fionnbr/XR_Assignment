# Found Footage

Name: Fionn Brien

Student Number: C23353086

Class Group: TU856

Video: 

[![YouTube](http://img.youtube.com/vi/W3vFVPRF3PE/0.jpg)](https://www.youtube.com/watch?v=W3vFVPRF3PE)


# Description of the project
Found Footage is an XR app created to teach users about films. It uses XR interaction to display information to users and features a multiple choice quiz with a pool of questions that will help users to retain what they've learned in the app.

# Instructions for use
This app is controlled using hand tracking adapted from the Godó Hands project that was shown to us in class.

1. On lauch, the user is presented with the main menu. This consists of the title and a button for the quiz mode of the game and the learning mode of the game. The user can press these buttons with their index finger.

![img1](images/demo2.jpg)

2. If the user presses the "Learn" button, they will be brought to the learning scene of the game. They will be presented with a "Menu" button that returns them to the Main Menu and a Bookshelf. The Bookshelf contains 15 DVDs with titles and covers.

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

The 3 main scenes of this project are the main menu, the learning mode and the quiz mode. 

I tried to create answers based on the [this source](https://researchschool.org.uk/durrington/news/how-effective-is-multiple-choice-quizzing-a-very-effective-b-effective-c-ineffective) to help users deduce the answers. I provided answers that they could rule out using logic, i.e. Zendaya, who wasn't even born yet, for the protagonist of Alien, alongside more competetive ones i.e. actresses that are around the same age/from the same era as Sigourney Weaver. This forces users to recall what they've learned to reason why an answer must be correct or incorrect.
# List of classes/assets in the project

| Class/asset | Source |
|-----------|-----------|
| analog.gd | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| analog.tscn | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| audio.gd | Self written |
| audio.tscn | Self written |
| bookcase.gd | Self written |
| bookcase.tscn | Self written |
| button.gd | From [Godó Hands](https://github.com/skooter500/hands) |
| button.tscn | From [Godó Hands](https://github.com/skooter500/hands)) |
| button_quiz.gd | Modified from [Godó Hands](https://github.com/skooter500/hands) |
| dvd.gd | Self written |
| dvd.tscn | Self written |
| found_footage.gd | Self written |
| godó_hands.tscn | From [Godó Hands](https://github.com/skooter500/hands) |
| godot_dude.tscn | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| godot_plushy.tscn | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| hand.gd | Modified from [Godó Hands](https://github.com/skooter500/hands) |
| highscore.gd | Self Written |
| label.tscn| Unused, from[Godó Hands](https://github.com/skooter500/hands) |
| learning.tscn | Self written |
| menu.tscn | Self written |
| movie_display.tscn | Self written |
| movie_display.gd | Self written |
| question.gd | Self written |
| question.tscn | Self written |
| recieve_signals.gd | Unused, from [Godó Hands](https://github.com/skooter500/hands) |
| right_hand.gd | Self written |
| root.tscn| Modified from [Godó Hands](https://github.com/skooter500/hands) |
| tip.tscn | From [Godó Hands](https://github.com/skooter500/hands) |
| xr_camera_3d.gd | From [Godó Hands](https://github.com/skooter500/hands) |
| ____1.jpg - ___3.jpg | From Google Images |
| movie-recorder-svgrepo-com.svg | Modified from [SVG Repo](https://www.svgrepo.com/svg/522195/movie-recorder) |
| wood.gdshader | From [Godot Shaders](https://godotshaders.com/shader/procedural-grain-wood-shader/) |
| Barlow-Black.ttf | From [Font2U](https://fonts2u.com/barlow-black.font) |
| boom_sfx.mp3 | Self Mase |
| buzz_sfx.mp3 | Self Made |
| ding_sfx.mp3 | Self Mase |
All remaining unspecified assets can be assumed to be from [Godó Hands](https://github.com/skooter500/hands)

# References
* [XR26 Repo](https://github.com/skooter500/xr26) - Tank Game in particular
* [Godó Hands](https://github.com/skooter500/hands)
* [Source on how Multi Choice Quizzes help in retaining information](https://researchschool.org.uk/durrington/news/how-effective-is-multiple-choice-quizzing-a-very-effective-b-effective-c-ineffective)
* [Wikipedia](https://www.wikipedia.org/)
* [Wood Shader I used for Bookshelf](https://godotshaders.com/shader/procedural-grain-wood-shader/)
* [App Icon](https://www.svgrepo.com/svg/522195/movie-recorder)
* [The Bookshelf in my room I took inspriation from](https://www.ikea.com/ie/en/p/billy-bookcase-oak-effect-90477385/#content)
* [Godot Tutorial](https://www.youtube.com/@Brackeys)
* [Claude](https://claude.ai/login) Prompt: "Could you add a newline \n after every 10th word in the text1 and text2 keys of each element of this JSON array?" Used Claude to format my text strings properly because they were very long and there was about 30 of them.

# What I am most proud of in the assignment
I'm really proud of how the learning mode of my XR game turned out. The idea of information about a dvd popping up all around a user when they pick one up came into my head when we were discussing the project in class and were shown some examples of projects from past years. I'm a big fan of films and I have a bit of a physical media collection, I think I've made a fun XR replica of that experience. I love the model of the bookshelf I made myself using CSGBoxes. I'm proud that I was able to get a version of it completed in the span of this semester. One regret I have is that I wasn't able to incorporate video clips in with the text and images. I ran into issues with github upload limits for downloaded videos and an extension I found for youtube links, so I had to drop it to focus on getting the project functional in time. If I were to return to the project in the future, which I probably will, I had a lot of fun, thats something I would address. I'd also think theres a possibility to expand the project into displaying info of real dvds in XR, using computer vision to read the titles.

# What I learned
I would say the main thing I learned working on the project was how to manage and swap between scenes in Godot. I created my own function to load a given scene and free the current scene.

Using the Tank Game example as a reference, I discovered how to instantiate multiple copies of scenes within a scene, these being the DVDs in the Bookshelf. I had to write my own code to give each of these DVDs their own attributes, such as title and the paths to the images that are to be displayed when a user picks up a DVD.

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

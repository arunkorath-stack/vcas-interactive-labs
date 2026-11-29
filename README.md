# VCAS Interactive Labs

Interactive, browser-based labs for BCA Honours, B.Sc Artificial Intelligence and B.Sc Cyber Security students at Vedavyasa College of Arts and Science, aligned module by module to the University of Calicut FYUGP 2024 syllabus.

Open the home page (GitHub Pages link in the About box) and pick a subject. Every lab has one section per syllabus module, a working simulator for each, "In real life" examples, exam tips, flashcards and a quiz.

## Structure

```
index.html            home page listing every lab by semester and programme
assets/lab.css        shared style
assets/lab.js         shared engine: navigation, progress, steppers, code tracer, quiz, flashcards
assets/vendor/        sql.js (SQLite compiled to WebAssembly, MIT licence) for the DBMS lab
<subject>/index.html  one folder per lab
```

No build step and no server code. Progress is saved only in each student's own browser.

To add a lab: copy an existing folder, change the content, and set its entry in `LABS` on the home page to built (`1`).

© Vedavyasa College of Arts and Science

# Bosquet

A 30-day reading-habit app for iPhone. Pick a genre, choose one of six classic books, read it inside the app for ten minutes a day, and check in to earn XP and grow from Graine to Bosquet.

**Team:** Akerke, Malika

## API
- [Gutendex](https://gutendex.com) ([documentation](https://github.com/garethbjohnson/gutendex)) gives the list of books for each genre.
- Covers and book texts come from [Project Gutenberg](https://www.gutenberg.org).
- Gutendex is a free server and is sometimes down. The list is always requested from Gutendex first. If it does not answer, the app shows a saved copy of the 36 titles.

## Screenshots
![Launch](Screenshots/launch.png)
![Explore](Screenshots/explore.png)
![Book list](Screenshots/list-loaded.jpg)
![Loading list](Screenshots/list-loading.png)
![Error list](Screenshots/list-error_2.png)
![Empty list](Screenshots/list-empty_2.png)
![Detail new](Screenshots/details-new.jpg)
![Setup](Screenshots/setup.png)
![Detail active](Screenshots/detail-active.jpg)
![Reader](Screenshots/reader.jpg)
![Reader loading](Screenshots/reader-loading_2.png)
![Reader error](Screenshots/reader-error.jpg)
![Day complete](Screenshots/day-complete.jpg)
![Level up](Screenshots/level-up.png)
![Progress](Screenshots/progress.png)

## Swift packages
- [Kingfisher](https://github.com/onevcat/Kingfisher): downloads and caches the book covers, and stops a wrong cover from appearing in a reused cell.

## Topics each of us led
- **Akerke:** project setup & Storyboard architecture, Gutendex API & `FallbackBookService`, in-app reader with pagination & saved progress, habit storage (`HabitStore` & `UserDefaults`), check-in logic, XP/levels, 30-day grid, Progress tab, polish & app icon.
- **Malika:** Day 8 QA & edge-case testing (loading, error, empty, and offline states), capturing all app screenshots, writing `README.md`, fresh-clone verification, and defense preparation.

## Design
Figma: https://www.figma.com/make/6A8njXjaIZpJ8tLjPWN1l2/Design-Bosquet-Habit-Tracker?t=cJ9nTQyUlRSmrJLF-1

## Run it
Open the `.xcodeproj` in Xcode, choose an iPhone simulator, press Run.
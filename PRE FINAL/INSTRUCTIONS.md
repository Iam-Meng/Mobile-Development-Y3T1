# W13 - Pre-final exam – `Task App`

Date, rules and project setup: see **[README.md](README.md)**.

The goal of this app is to manage tasks and assign them to members.
The app has 2 screens: the **Tasks screen** (all tasks) and the **Task form** (to add a task).

| Tasks screen | Task form |
|:---:|:---:|
| ![Tasks screen](images/1-tasks-screen.png) | ![Task form](images/2-task-form.png) |

## A – Model and service (5 pts)

- **Q1 (5 pts)** – Update the model so it matches this UML diagram:

![UML diagram](images/3-uml.png)

A `Task` has a `title`, a `durationInHours` and a list of `members`. `Member` is an enum (already provided in `models/member.dart`).

### `TaskService` (`services/task_service.dart`)

The list of tasks is handled by a `TaskService`, not by the screens:

| Member | Description |
|---|---|
| `tasks` | All the tasks. Start with a few tasks as mock data. |
| `addTask(Task task)` | Adds a task to the list. |

- Create **one** `TaskService` in `main.dart`, and pass it to the screens that need it (constructor parameter).
- The screens read and add tasks **through the service**: they do not keep their own list of tasks.

## B – Tasks screen (50 pts)

- **Q1 (5 pts)** – The Tasks screen displays all tasks of the `TaskService`.

- **Q2 (5 pts)** – The task tile displays the task information: title, members and duration.

![Task tile](images/4-task-tile.png)

- **Q3 (15 pts)** – The duration chip (`widgets/chips/duration_chip.dart`) displays the duration with a background color. It must be a **reusable widget**.

| Duration | Background color |
|---|---|
| Less than 10 h | green |
| 10 h to 20 h | orange |
| More than 20 h | red |

![2 H chip](images/6-chip-green.png) ![15 H chip](images/13-chip-orange.png) ![23 H chip](images/5-chip-red.png)

- **Q4 (10 pts)** – The members assigned to the task are displayed below the title.

![Task members](images/7-task-members.png)

- **Q5 (10 pts)** – The total duration of all tasks is displayed in the header.

![Total duration in the header](images/8-total-duration.png)

- **Q6 (5 pts)** – Clicking the **+** button opens the Task form. When going back to the Tasks screen, the new task is added (if one was created).

![The + button opens the Task form](images/9-add-button.png)

## C – Task form (45 pts)

![Task form with errors](images/10-form-errors.png)

- **Q1 (5 pts)** – The task title must not be empty.
- **Q2 (5 pts)** – The duration (hours) must be an integer between 1 and 30.

| Input | Rule | Error message |
|---|---|---|
| Title | Not empty | `Enter a task title` |
| Duration | An integer | `Enter a number of hours` |
| | Between 1 and 30 | `Enter a duration between 1 and 30 hours` |

- **Q3 (10 pts)** – The form displays each member in a tile.

![Member tiles](images/11-member-tiles.png)

- **Q4 (20 pts)** – The user can select and unselect members. The form displays the number of selected members.

![Selected members](images/12-selected-members.png)

- **Q5 (5 pts)** – Clicking **Create Task**: if an input is not valid, display the errors and stay on the form. Otherwise, add the new task to the `TaskService` and go back to the Tasks screen, which now shows the new task.

## Flutter reference

```dart
// 1. Chip: display information, such as the duration of a task
Chip(
  label: Text("Female"),
  backgroundColor: Colors.pink.shade100,
);

// 2. CircleAvatar with an AssetImage: display an avatar
CircleAvatar(
  radius: 25,
  backgroundImage: AssetImage(imagePath),
),

// 3. Navigation: open a screen, wait until it is closed, then close it
await Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const ColorScreen()),
);
Navigator.pop(context);
```

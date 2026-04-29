# Coderz Final Project / Split The Bill

Application that allows users to create trips, invite friends, add expeneses, and settle any debts.

# Extensions

1. Application is able to handle multiple trips, allowing users to be a part of many different trips at the same time.
2. Application allows users to select who is sharing within an expense, meaning that not everyone in the group is forced to share an expense if they didn't partake.

# How to Run
Pre-reqs
- Docker Desktop
- VSCode
- VSCode Dev Containers Extension

1. Clone the repository with the following command.

- git clone https://github.com/cse3901-osu-2026sp-910/coderz_final_project.git

2. Open Docker Desktop and Re-open the folder in the dev container.

- Press Ctrl+Shift+P (on Windows) or Cmd+Shift+P (on Mac)
- Type "Dev Containers: Open Folder in Container..."
- Navigate to the cloned repo and select open

3. Wait a bit if this is the first time using the application, it will likely take a minute to download required components.

4. Once open, initialize the application.

- Open up a terminal
- Run the command "bundle install" to install required gems
- Run the command "rails db:migrate"

5. Start the rails server and access the application

- Run the command "rails server"
- Access the application on the provided site, likely "http://localhost:3000/"

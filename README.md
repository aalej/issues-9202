# Repro for issue 9202

# Steps to reproduce 

1. Run `firebase emulators:start --project demo-project`
2. On a separate terminal, run `flutter run -d chrome`
3. On the running web app, open the developer console
   - `Cmd + Option + J` on mac
   - `Ctrl + Shift + J` on linux and windows
3. Enter a sample user name
4. Click the "Create User" button
   - Console logs should show
```
Created user
```
5. Click the "List Users" button
   - Console logs should show
```
---- USER INFO ----
Steve
1759142727
```

6. Running the `ListEverything` query also lists the user
```
{
  "users": [
    {
      "createdAt": "2025-09-29T10:45:27.000000Z",
      "id": "b6833844c6654e54b7be986c14f795eb",
      "name": "Steve"
    }
  ]
}
```
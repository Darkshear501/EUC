# Windows User Profile Cleanup at Logoff (Example)

## Overview
This repository contains a PowerShell script and a corresponding Windows Task Scheduler XML export that demonstrate one possible approach for removing a local Windows user profile at logoff.

The primary intended use case is image preparation workflows, such as Amazon WorkSpaces custom image creation, where a user profile must be removed from the system prior to capturing or publishing an image.

This repository is provided strictly as reference and example code.

## Important Disclaimer
This code is not production-ready.

It is intended only for non-production environments, such as labs, test systems, proof-of-concept deployments, or disposable Windows environments.

Profile deletion is destructive and irreversible.

By using this code, you acknowledge that:
- You are responsible for reviewing, testing, and validating all behavior
- You understand the impact of automated profile deletion
- You will ensure alignment with your organization’s security, operational, and change-management policies
- Any use beyond a lab or test environment is entirely at your own risk

This repository is provided “as is”, without warranty of any kind, express or implied.

## Repository Contents
- PowerShell script (.ps1)  
  Deletes a specified local user profile using the Remove-CimInstance cmdlet. The script does not prompt for confirmation in order to support automated execution.

- Windows Task Scheduler XML (.xml)  
  Example scheduled task configuration that executes the script when a user logoff event is detected.

## Behavior and Design Notes
- The PowerShell script targets the user explicitly specified when the script is called
- Profile removal occurs without interactive confirmation
- The scheduled task is intended to run at logoff to enable cleanup before image capture

If using the scheduled task approach, you must either disable the task as part of a post-imaging step, or modify the task logic so it only triggers for a specific user logoff event. Leaving the task enabled without proper scoping may result in unintended profile deletion or unnecessary repeat runs taht will add overhead.

## Usage Notes
Review both the PowerShell script and the Task Scheduler configuration carefully before use. Validate behavior in an isolated test environment. Minor adjustments may be required depending on your Windows configuration, identity model, and imaging workflow.

## License
This project is licensed under the MIT License. See the LICENSE file for details.

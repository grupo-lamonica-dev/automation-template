# setup_github.ps1
# Run this script from the automation-template directory after running `gh auth login`

Write-Host "Creating automation-template repository on GitHub..."
gh repo create grupo-lamonica-dev/automation-template --public --source=. --description "Automation template for AI agents and workflows" --push

Write-Host "Creating GitHub labels..."
gh label create automation --color FF5733 --force
gh label create ai-agent --color 8A2BE2 --force
gh label create bug --color d73a4a --force
gh label create feature --color 0E8A16 --force
gh label create enhancement --color a2eeef --force
gh label create priority-high --color B60205 --force
gh label create priority-medium --color FBCA04 --force
gh label create priority-low --color 0E8A16 --force
gh label create blocked --color 000000 --force
gh label create needs-review --color FBCA04 --force


Write-Host "Initial commit and push..."
git add .
git commit -m "initial automation template"
git branch -M main
git push -u origin main

Write-Host "Marking as template repository..."
gh repo edit grupo-lamonica-dev/automation-template --template

Write-Host "Creating automation-playbook repository..."
cd ..
gh repo create grupo-lamonica-dev/automation-playbook --public --clone
cd automation-playbook
mkdir architecture, best-practices, prompts, checklists -ErrorAction SilentlyContinue
New-Item -ItemType File README.md -ErrorAction SilentlyContinue
git add .
git commit -m "initial playbook structure"
git push -u origin main

Write-Host "Setup Complete!"

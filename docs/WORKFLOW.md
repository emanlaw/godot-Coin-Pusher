# 🔄 Development Workflow

## 📋 Daily Development Process

### 1. Planning Phase
1. Review `docs/ISSUES.md` for critical bugs
2. Check `docs/FEATURES.md` for next priorities  
3. Update current sprint tasks
4. Set daily goals

### 2. Development Phase
1. Create feature branch: `git checkout -b feature/feature-name`
2. Implement changes
3. Test locally with Godot
4. Update documentation as needed

### 3. Documentation Phase
1. **For New Features**: Add to `docs/COMPLETED.md`
2. **For Bug Fixes**: Mark as completed in `docs/ISSUES.md`
3. **For Research/Decisions**: Add to `docs/NOTES.md`
4. **For Ideas**: Add to `docs/FEATURES.md` or `docs/NOTES.md`

### 4. Commit & Push
1. `git add .`
2. `git commit -m "Descriptive commit message"`
3. `git push origin feature/feature-name`
4. Test final build

## 🏷️ Git Commit Message Convention

### Format
```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

### Types
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation only
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

### Examples
```bash
feat(gameplay): add golden coin with 50 point value
fix(physics): correct coin collision detection
docs(readme): update installation instructions
style(ui): improve button styling and layout
refactor(save): optimize data serialization
```

## 🐛 Bug Tracking Workflow

### 1. Report Bug
1. Add to `docs/ISSUES.md` with template
2. Assign priority (Critical/High/Medium/Low)
3. Add reproduction steps
4. Label with appropriate tags

### 2. Fix Bug
1. Create branch: `git checkout -b bugfix/issue-number`
2. Implement fix
3. Test thoroughly
4. Update issue status to "Fixed" 

### 3. Verify Fix
1. Test in different scenarios
2. Mark as "Closed" in `docs/ISSUES.md`
3. Move to `docs/COMPLETED.md`

## 🚀 Feature Development Workflow

### 1. Plan Feature
1. Add detailed description to `docs/FEATURES.md`
2. Break down into smaller tasks
3. Estimate time and dependencies
4. Set priority level

### 2. Implement Feature
1. Create branch: `git checkout -b feature/feature-name`
2. Implement incrementally
3. Test each component
4. Update documentation

### 3. Complete Feature
1. Final testing
2. Update `docs/COMPLETED.md`
3. Remove from `docs/FEATURES.md` planning section
4. Merge to main branch

## 📱 Testing Workflow

### Daily Testing Checklist
- [ ] Game starts without errors
- [ ] Coin dropping works correctly
- [ ] Pusher animation is smooth
- [ ] UI buttons respond properly
- [ ] Save/load functions work
- [ ] No console errors

### Pre-Release Testing
- [ ] Full gameplay session test
- [ ] Achievement system test
- [ ] Daily reward system test
- [ ] Performance test (mobile)
- [ ] Memory usage check
- [ ] Battery usage test

## 🔄 Release Workflow

### Version Numbering
- Format: `MAJOR.MINOR.PATCH`
- Example: `1.0.0` → `1.0.1` (patch) → `1.1.0` (minor) → `2.0.0` (major)

### Release Checklist
- [ ] All critical bugs fixed
- [ ] New features tested
- [ ] Documentation updated
- [ ] Version number updated
- [ ] Release notes written
- [ ] Build tested on target platforms

### Git Tags
```bash
git tag -a v1.0.0 -m "Initial release"
git push origin v1.0.0
```

## 🤝 Collaboration Workflow

### Code Reviews
1. Create pull request
2. Review against checklist:
   - [ ] Code follows project style
   - [ ] Documentation updated
   - [ ] Tests pass
   - [ ] No breaking changes
3. Approve and merge

### Communication
- Use issue comments for bug discussions
- Feature discussions in `docs/NOTES.md`
- Daily progress updates in commit messages
- Major decisions documented in `docs/NOTES.md`

## 📊 Progress Tracking

### Weekly Review
1. Review completed tasks in `docs/COMPLETED.md`
2. Assess progress on `docs/FEATURES.md` roadmap
3. Prioritize next week's tasks
4. Update project timeline

### Monthly Milestones
1. Major feature releases
2. Performance optimizations
3. Platform-specific builds
4. User feedback integration

---

This workflow ensures organized development, proper documentation, and efficient collaboration while maintaining code quality and project momentum.

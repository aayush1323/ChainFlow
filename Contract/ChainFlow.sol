// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ChainFlow {
    struct Task {
        uint256 id;
        string description;
        bool completed;
    }

    uint256 public taskCount;
    mapping(uint256 => Task) public tasks;

    event TaskCreated(uint256 taskId, string description);
    event TaskUpdated(uint256 taskId, bool completed);

    // Core Function 1: Create a new task
    function createTask(string memory _description) public {
        taskCount++;
        tasks[taskCount] = Task(taskCount, _description, false);
        emit TaskCreated(taskCount, _description);
    }

    // Core Function 2: Mark task as completed or not
    function updateTaskStatus(uint256 _taskId, bool _completed) public {
        require(_taskId > 0 && _taskId <= taskCount, "Task does not exist");
        tasks[_taskId].completed = _completed;
        emit TaskUpdated(_taskId, _completed);
    }

    // Core Function 3: Retrieve a task
    function getTask(uint256 _taskId)
        public
        view
        returns (uint256, string memory, bool)
    {
        Task memory t = tasks[_taskId];
        return (t.id, t.description, t.completed);
    }
}

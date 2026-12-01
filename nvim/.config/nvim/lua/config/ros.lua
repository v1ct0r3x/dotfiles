-- Detect ROS, RViz, and Gazebo robotics files before FileType events fire
vim.filetype.add({
	extension = {
		urdf = "xml",
		xacro = "xml",
		sdf = "xml",
		srdf = "xml",
		world = "xml",
		launch = "xml",
		rviz = "yaml",
	},
})

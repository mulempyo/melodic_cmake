#!/usr/bin/env bash
set -eo pipefail

if [ -f /opt/ros/melodic/setup.bash ]; then
  source /opt/ros/melodic/setup.bash
fi

cd /home/user/catkin_ws

catkin_make --pkg darknet_ros darknet_ros_3d mpc_ros time_mpc_planner

if [ -f ./devel/setup.bash ]; then
  source ./devel/setup.bash
fi

exec bash -l
resource "aws_lb" "alb" {

  name               = "ecs-alb"
  load_balancer_type = "application"

  subnets         = module.vpc.public_subnets
  security_groups = [aws_security_group.alb_sg.id]
}


resource "aws_lb_target_group" "tg" {

  name        = "ecs-target"
  port        = 8000
  protocol    = "HTTP"
  target_type = "ip"

  vpc_id = module.vpc.vpc_id

  health_check {
    path = "/"
  }
}

resource "aws_lb_listener" "listener" {

  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {

    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}

resource "aws_ecs_service" "service" {

  name            = "ecs-service"
  cluster         = aws_ecs_cluster.cluster.id
  task_definition = aws_ecs_task_definition.task.arn

  launch_type   = "FARGATE"
  desired_count = 1
  depends_on = [
    aws_lb_listener.listener
  ]

  network_configuration {

    subnets         = module.vpc.private_subnets
    security_groups = [aws_security_group.ecs_sg.id]
  }

  load_balancer {

    target_group_arn = aws_lb_target_group.tg.arn
    container_name   = "simple-api"
    container_port   = 8000
  }
}
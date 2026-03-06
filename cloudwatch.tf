resource "aws_cloudwatch_metric_alarm" "task_zero" {

  alarm_name = "ecs-task-count-zero"

  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 1
  metric_name         = "RunningTaskCount"
  namespace           = "AWS/ECS"
  period              = 60
  statistic           = "Average"
  threshold           = 1
}

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {

  alarm_name = "alb-5xx-errors"

  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1

  metric_name = "HTTPCode_ELB_5XX_Count"
  namespace   = "AWS/ApplicationELB"

  period    = 60
  statistic = "Sum"

  threshold = 10

  dimensions = {
    LoadBalancer = aws_lb.alb.arn_suffix
  }
}
data "aws_ssm_parameter" "container_image" {
  name = "/cicd/simple-api/image-uri"
}
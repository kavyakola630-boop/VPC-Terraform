variable "network_info" {
  description = "mynetwork"
  type = object({
    vpccidr = string
    vpcname = string
    subnets = list(object({
      subnetcidr  = list(string)
      subnetnames = list(string)
      subnetaz    = list(string)
    }))
  })
  default = {
    vpccidr = "10.0.0.0/16"
    vpcname = "myfirstvpc"
    subnets = [{
      subnetcidr  = ["10.0.0.0/24", "10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
      subnetnames = ["sub1", "sub2", "sub3", "sub4"]
      subnetaz    = ["ap-south-1a", "ap-south-1b", "ap-south-1c", "ap-south-1c"]
    }]
  }
}
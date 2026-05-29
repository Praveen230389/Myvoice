if they're the same file. So keep that in mind. You can split up your code however
makes sense to you. You can have a compute.tf, networking.tf, whatever you'd like. It's all
processed the same as long as it's in the same directory. So let's go ahead and create this
VPC resource. So I'm going to type resource AWS VPC, just like so. So this of course is specifying
that I want a resource. Where here I wanted a provider, here I want a resource. Now once again
let's name this VPC. I'm going to name it MTC for more than certified, VPC just like so. And then
I'm going to use some curly braces here. This will wrap our entire resource. Then I want to specify
that CIDR block. And in my case, I'm going to do 10.123.0.0.16. If you've taken my other courses,
you've probably seen this CIDR block before. Now under that, let's say I want to enable DNS host
names.

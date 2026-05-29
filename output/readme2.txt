as if they're the same file. So keep that in mind. You can split up your code however
makes sense to you. You can have a compute.tf, networking.tf, whatever you'd like. It's all
processed the same as long as it's in the same directory. So let's go ahead and create this
VPC resource. So I'm going to type resource AWS VPC, just like so. So this of course is specifying
that I want a resource. Where here I wanted a provider, here I want a resource. Now once again
let's name this VPC. I'm going to name it MTC for more than certified, VPC just like so. And then
I'm going to use some curly braces here. This will wrap our entire resource. Then I want to specify
that CIDR block. And in my case, I'm going to do 10.123.0.0.16. If you've taken my other courses,
you've probably seen this CIDR block before. Now under that, let's say I want to enable DNS host
names. As you remember, DNS host names defaults to faults. So if I want to enable this, I need to
make sure that I add it. So I'll go ahead and enable DNS host names equals true, just like so.
And if I wanted to, I can also say enable DNS support equals true. Now we don't have to because
this is assumed. However, depending on your development team, you might want to ensure that
this is explicitly mentioned. Your team may not understand what's default for your VPC.
And it might be very helpful to be very explicit and specify some things that default is true as
true just to ensure that one, it's easy to modify. And two, your team knows that this is enabled.
Again, not required, but it's something you might want to do. Now under that, we're going to specify
some tags and I just want a name for it. And I'm just going to name it Dev, just like so. So I know
that this is my Dev VPC whenever I go searching. All right. And as you can see, I've got my two curly
braces here. One is to enclose these tags and one is to enclose this resource. So that's all I need
there. Let's go ahead and run a Terraform plan, just like so. And what this is going to do is let
us know what we're trying to build. Just like so, as you can see, we've got all of these new pieces
that are going to be created within our VPC resource. We're going to have our CIDR block
and ARN will be created, which we won't know until we actually apply it. And the same with a lot of
this other information, such as the ID. We will not know until we apply it. Now, as you can see,
we've got these green plus marks. That means that these are all being added. So that all looks good.
We've got one actual resource, awsvpc.mtcvpc to add. So what we want to do next is apply. We'll
run a Terraform apply, just like so. And as you can see, it basically runs another plan
and then asks us to confirm. And to confirm, I'm going to type yes, scroll this up a little bit,
and our VPC is being created. All right, perfect. Our apply is now complete. So if we go over here
to our AWS pane, I'm going to click no here. I do not need us east one right now because I am in
us west. I'm then going to click on resources. And as you can see, I've actually got some resources
already shown here. That's from a previous installation. If you click on this little sprocket,
type aws colon colon ec2 colon colon VPC. You can also search for VPC. You can see
that that's been added. Go ahead and check mark that and click okay to ensure that resource is
added. Then if you click on it, you'll see our brand new VPC is here. So there's our cider block,
our default network, ACL, default security group. It looks like everything is here. Enable DNS host
names is true. Enable DNS support is true. We're going to take a slight detour from building
to dive into the Terraform state a bit. So we better understand how information about our
deployment is stored for Terraform to use. This is probably one of the most important concepts
with Terraform. So make sure you read over the documentation a good bit if you really want to
understand how things work. But essentially, we're just going to take a look here and see
exactly what is stored in our state as we deploy resources. As you can see, there's a lot here in
the docs. And we're going to explore several pieces of this as we build our infrastructure.

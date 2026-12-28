# Foundation API Reference

## Package `strata.gpu`

### Types

#### `Buffer`

```foundation
struct Buffer
```

Fields:

- `Handle u64 = 0`
- `Memory u64 = 0`
- `Size u32 = 0`
- `Data *u8`

#### `Device`

```foundation
struct Device
```

Fields:

- `Input Input = Input {}`
- `KeepEscape bool = false`

  / Leaves the Escape key to the program.

##### Methods

###### `Begin`

```foundation
fn Begin(&self) u32
```

###### `BeginPass`

```foundation
fn BeginPass(&self, width u32, height u32) void
```

###### `Close`

```foundation
fn Close(&self) void
```

###### `Compute`

```foundation
fn Compute(&self, path String) u32
```

###### `CopyBuffer`

```foundation
fn CopyBuffer(&self, source u32, from u32, target u32, to u32, length u32) void
```

###### `CreateBuffer`

```foundation
fn CreateBuffer(&self, size u32, host bool) u32
```

###### `CreateImage`

```foundation
fn CreateImage(&self, options ImageOptions) u32
```

###### `Dispatch`

```foundation
fn Dispatch(&self, program u32, x u32, y u32, z u32) void
```

###### `Draw`

```foundation
fn Draw(self, program u32, vertices u32, instances u32) void
```

###### `DrawIndexed`

```foundation
fn DrawIndexed(self, program u32, indices u32, first u32, count u32, instances u32, instance u32) void
```

###### `DrawIndirect`

```foundation
fn DrawIndirect(self, program u32, indices u32, commands u32, offset u32, count u32) void
```

###### `Drawable`

/ Returns the drawable size, or None while the window is hidden.

```foundation
fn Drawable(&self) Option<Size>
```

###### `Elapsed`

/ Milliseconds between the first and the last mark of the newest finished frame.

```foundation
fn Elapsed(self) f64
```

###### `EndPass`

```foundation
fn EndPass(&self) void
```

###### `Export`

/ Submits the frame, waits for it and writes the RGBA8 image to a file.

```foundation
fn Export(&self, image u32, buffer u32, path String) bool
```

###### `Fill`

/ Copies tightly packed texels from a host buffer into one mip and layer.

```foundation
fn Fill(&self, buffer u32, offset u32, image u32, mip u32, layer u32, x i32, y i32, width u32, height u32) void
```

###### `Fullscreen`

/ Fills the screen or returns to the window. The next frame has the new size.

```foundation
fn Fullscreen(self, on bool) void
```

###### `Held`

/ Reports whether the key with this SDL scan code is held.

```foundation
fn Held(self, code u32) bool
```

###### `Idle`

```foundation
fn Idle(self) void
```

###### `Mark`

/ Closes the timed span that started at the previous mark.

```foundation
fn Mark(&self, name u32) void
```

###### `Memory`

/ The memory of the buffers, to write into them without the device.

```foundation
fn Memory(self) Memory
```

###### `Milliseconds`

```foundation
fn Milliseconds(self, name u32) f64
```

###### `Mipmaps`

```foundation
fn Mipmaps(&self, id u32) void
```

###### `Order`

/ Orders storage buffer writes before any later read.

```foundation
fn Order(self) void
```

###### `Poll`

/ Collects window, mouse and keyboard events. Returns false when the player closes the window.

```foundation
fn Poll(&self) bool
```

###### `Present`

/ Submits the frame and shows the image. Returns false when the frame was skipped.

```foundation
fn Present(&self, id u32) bool
```

###### `Raster`

```foundation
fn Raster(&self, vertexPath String, fragmentPath String, options RasterOptions) u32
```

###### `ReadReal`

```foundation
fn ReadReal(self, id u32, word u32) f64
```

###### `ReadWord`

```foundation
fn ReadWord(self, id u32, word u32) u32
```

###### `Real`

```foundation
fn Real(self, index u32, value f64) void
```

###### `ReleaseBuffer`

/ Frees an idle buffer. Its identifier is not reused.

```foundation
fn ReleaseBuffer(&self, id u32) void
```

###### `ResetTimes`

```foundation
fn ResetTimes(&self) void
```

###### `Sample`

```foundation
fn Sample(&self, image u32) void
```

###### `Save`

/ Writes the first bytes of a host buffer to a file.

```foundation
fn Save(self, id u32, length u32, path String) bool
```

###### `Slot`

```foundation
fn Slot(self) u32
```

###### `StorageLevel`

/ Registers one mip and layer of an image as its own storage slot.

```foundation
fn StorageLevel(&self, image u32, mip u32, layer u32) u32
```

###### `Store`

```foundation
fn Store(&self, image u32) void
```

###### `Submit`

```foundation
fn Submit(&self) void
```

###### `Target`

```foundation
fn Target(&self, id u32, slice u32, load Load) void
```

###### `Typing`

/ Starts or ends typing. While it is on, an input method may keep letters from Held and Key.

```foundation
fn Typing(self, on bool) void
```

###### `Whole`

```foundation
fn Whole(self, index u32, value i32) void
```

###### `WindowSize`

/ Drawable size of the window as of the last call of Drawable.

```foundation
fn WindowSize(self) Size
```

###### `Word`

```foundation
fn Word(self, index u32, value u32) void
```

###### `WriteBytes`

```foundation
fn WriteBytes(self, id u32, offset u32, data Bytes) void
```

###### `WriteReal`

```foundation
fn WriteReal(self, id u32, word u32, value f64) void
```

###### `WriteWord`

```foundation
fn WriteWord(self, id u32, word u32, value u32) void
```

#### `Image`

```foundation
struct Image
```

Fields:

- `Handle u64 = 0`
- `View u64 = 0`
- `Levels *u64`
- `Memory u64 = 0`
- `Format i32 = 0`
- `Width u32 = 0`
- `Height u32 = 0`
- `Layers u32 = 0`
- `Mips u32 = 0`
- `Volume bool = false`
- `Layout i32 = 0`
- `Stage u64 = 0`
- `Access u64 = 0`

#### `ImageOptions`

```foundation
struct ImageOptions
```

Fields:

- `Format Format`
- `Width u32`
- `Height u32`
- `Layers u32 = 1`
- `Mips u32 = 1`
- `Shape Shape = Shape.Plain`

#### `Input`

/ Mouse and keyboard changes since the previous Poll. Positions are drawable pixels.

```foundation
struct Input
```

Fields:

- `X f64 = 0.0`
- `Y f64 = 0.0`
- `MoveX f64 = 0.0`
- `MoveY f64 = 0.0`
- `Wheel f64 = 0.0`
- `Scale f64 = 1.0`

  / Drawable pixels for each window unit.
- `Text String = ""`

  / Characters typed while Device.Typing is on, after the keyboard layout.

##### Methods

###### `Control`

/ Reports whether Control was held for the last key press.

```foundation
fn Control(self) bool
```

###### `DoubleClick`

```foundation
fn DoubleClick(self) bool
```

###### `Down`

/ Buttons are 1 left, 2 middle and 3 right.

```foundation
fn Down(self, button u32) bool
```

###### `Key`

/ Reports a key press or repeat by SDL scan code.

```foundation
fn Key(self, code u32) bool
```

###### `Pressed`

```foundation
fn Pressed(self, button u32) bool
```

###### `Released`

```foundation
fn Released(self, button u32) bool
```

###### `Shift`

```foundation
fn Shift(self) bool
```

#### `Limits`

```foundation
struct Limits
```

Fields:

- `Images u32 = 160`
- `Buffers u32 = 32`
- `Programs u32 = 64`
- `Spans u32 = 32`
- `Frames u32 = 2`
- `Barriers u32 = 64`
- `Words u32 = 32`

#### `Memory`

/ The part of a device that reads and writes buffers which the host can see. It is small, can be kept beside the number of a buffer, and is valid as long as the device.

```foundation
struct Memory
```

##### Methods

###### `ReadReal`

```foundation
fn ReadReal(self, id u32, word u32) f64
```

###### `ReadWord`

```foundation
fn ReadWord(self, id u32, word u32) u32
```

###### `WriteReal`

```foundation
fn WriteReal(self, id u32, word u32, value f64) void
```

###### `WriteWord`

```foundation
fn WriteWord(self, id u32, word u32, value u32) void
```

#### `Options`

```foundation
struct Options
```

Fields:

- `Title String = "Strata"`
- `Windowed bool = false`
- `Software bool = false`
- `Width i32 = 1280`
- `Height i32 = 720`

#### `Pad`

/ The first connected game controller. Call Refresh once per frame after Poll.

```foundation
struct Pad
```

##### Methods

###### `Axis`

/ Returns an axis from minus one to one without its dead zone.

```foundation
fn Axis(self, axis i32) f64
```

###### `Held`

```foundation
fn Held(self, button i32) bool
```

###### `Refresh`

```foundation
fn Refresh(&self) void
```

#### `Program`

```foundation
struct Program
```

Fields:

- `Handle u64 = 0`
- `Point i32 = 0`

#### `RasterOptions`

```foundation
struct RasterOptions
```

Fields:

- `Colors [4]Option<Format> = [.None, .None, .None, .None]`
- `TwoSided bool = false`
- `Shadow bool = false`
- `Blend bool = false`
- `DepthTest bool = true`
- `DepthWrite bool = true`
- `DepthEqual bool = false`

#### `Size`

```foundation
struct Size
```

Fields:

- `Width u32`
- `Height u32`

#### `Slot`

```foundation
struct Slot
```

Fields:

- `Pool u64 = 0`
- `Commands usize = 0`
- `Fence u64 = 0`
- `Acquired u64 = 0`
- `Queries u64 = 0`
- `Marks u32 = 0`
- `Pending bool = false`

#### `Speaker`

/ A stereo output at 48 kHz that the game fills between frames.

```foundation
struct Speaker
```

Fields:

- `Pushed u64 = 0`
- `Gaps u32 = 0`

##### Methods

###### `Close`

```foundation
fn Close(&self) void
```

###### `Push`

/ Queues packed pairs of signed 16 bit samples, left in the low half.

```foundation
fn Push(&self, pairs [u32]) void
```

###### `Wanted`

/ Returns the sample pairs needed to keep the given number of pairs queued.

```foundation
fn Wanted(&self, depth u32) u32
```

#### `Swapchain`

```foundation
struct Swapchain
```

#### `VkApplicationInfo`

```foundation
struct VkApplicationInfo
```

Fields:

- `SType i32 = 0`
- `PNext usize = 0`
- `PApplicationName usize = 0`
- `ApplicationVersion u32 = 0`
- `PEngineName usize = 0`
- `EngineVersion u32 = 0`
- `ApiVersion u32 = 0`

#### `VkBufferCopy`

```foundation
struct VkBufferCopy
```

Fields:

- `SrcOffset u64 = 0`
- `DstOffset u64 = 0`
- `Size u64 = 0`

#### `VkBufferCreateInfo`

```foundation
struct VkBufferCreateInfo
```

Fields:

- `SType i32 = 12`
- `PNext usize = 0`
- `Flags u32 = 0`
- `Size u64 = 0`
- `Usage u32 = 0`
- `SharingMode i32 = 0`
- `QueueFamilyIndexCount u32 = 0`
- `PQueueFamilyIndices usize = 0`

#### `VkBufferImageCopy`

```foundation
struct VkBufferImageCopy
```

Fields:

- `BufferOffset u64 = 0`
- `BufferRowLength u32 = 0`
- `BufferImageHeight u32 = 0`
- `ImageSubresource VkImageSubresourceLayers = VkImageSubresourceLayers {}`
- `ImageOffset VkOffset3D = VkOffset3D {}`
- `ImageExtent VkExtent3D = VkExtent3D {}`

#### `VkBufferMemoryBarrier2`

```foundation
struct VkBufferMemoryBarrier2
```

Fields:

- `SType i32 = 1000314001`
- `PNext usize = 0`
- `SrcStageMask u64 = 0`
- `SrcAccessMask u64 = 0`
- `DstStageMask u64 = 0`
- `DstAccessMask u64 = 0`
- `SrcQueueFamilyIndex u32 = 0`
- `DstQueueFamilyIndex u32 = 0`
- `Buffer u64 = 0`
- `Offset u64 = 0`
- `Size u64 = 0`

#### `VkCommandBufferAllocateInfo`

```foundation
struct VkCommandBufferAllocateInfo
```

Fields:

- `SType i32 = 40`
- `PNext usize = 0`
- `CommandPool u64 = 0`
- `Level i32 = 0`
- `CommandBufferCount u32 = 0`

#### `VkCommandBufferBeginInfo`

```foundation
struct VkCommandBufferBeginInfo
```

Fields:

- `SType i32 = 42`
- `PNext usize = 0`
- `Flags u32 = 0`
- `PInheritanceInfo usize = 0`

#### `VkCommandBufferInheritanceInfo`

```foundation
struct VkCommandBufferInheritanceInfo
```

Fields:

- `SType i32 = 41`
- `PNext usize = 0`
- `RenderPass u64 = 0`
- `Subpass u32 = 0`
- `Framebuffer u64 = 0`
- `OcclusionQueryEnable u32 = 0`
- `QueryFlags u32 = 0`
- `PipelineStatistics u32 = 0`

#### `VkCommandBufferSubmitInfo`

```foundation
struct VkCommandBufferSubmitInfo
```

Fields:

- `SType i32 = 1000314006`
- `PNext usize = 0`
- `CommandBuffer usize = 0`
- `DeviceMask u32 = 0`

#### `VkCommandPoolCreateInfo`

```foundation
struct VkCommandPoolCreateInfo
```

Fields:

- `SType i32 = 39`
- `PNext usize = 0`
- `Flags u32 = 0`
- `QueueFamilyIndex u32 = 0`

#### `VkComponentMapping`

```foundation
struct VkComponentMapping
```

Fields:

- `R i32 = 0`
- `G i32 = 0`
- `B i32 = 0`
- `A i32 = 0`

#### `VkComputePipelineCreateInfo`

```foundation
struct VkComputePipelineCreateInfo
```

Fields:

- `SType i32 = 29`
- `PNext usize = 0`
- `Flags u32 = 0`
- `Stage VkPipelineShaderStageCreateInfo = VkPipelineShaderStageCreateInfo {}`
- `Layout u64 = 0`
- `BasePipelineHandle u64 = 0`
- `BasePipelineIndex i32 = 0`

#### `VkCopyDescriptorSet`

```foundation
struct VkCopyDescriptorSet
```

Fields:

- `SType i32 = 36`
- `PNext usize = 0`
- `SrcSet u64 = 0`
- `SrcBinding u32 = 0`
- `SrcArrayElement u32 = 0`
- `DstSet u64 = 0`
- `DstBinding u32 = 0`
- `DstArrayElement u32 = 0`
- `DescriptorCount u32 = 0`

#### `VkDependencyInfo`

```foundation
struct VkDependencyInfo
```

Fields:

- `SType i32 = 1000314003`
- `PNext usize = 0`
- `DependencyFlags u32 = 0`
- `MemoryBarrierCount u32 = 0`
- `PMemoryBarriers usize = 0`
- `BufferMemoryBarrierCount u32 = 0`
- `PBufferMemoryBarriers usize = 0`
- `ImageMemoryBarrierCount u32 = 0`
- `PImageMemoryBarriers usize = 0`

#### `VkDescriptorBufferInfo`

```foundation
struct VkDescriptorBufferInfo
```

Fields:

- `Buffer u64 = 0`
- `Offset u64 = 0`
- `Range u64 = 0`

#### `VkDescriptorImageInfo`

```foundation
struct VkDescriptorImageInfo
```

Fields:

- `Sampler u64 = 0`
- `ImageView u64 = 0`
- `ImageLayout i32 = 0`

#### `VkDescriptorPoolCreateInfo`

```foundation
struct VkDescriptorPoolCreateInfo
```

Fields:

- `SType i32 = 33`
- `PNext usize = 0`
- `Flags u32 = 0`
- `MaxSets u32 = 0`
- `PoolSizeCount u32 = 0`
- `PPoolSizes usize = 0`

#### `VkDescriptorPoolSize`

```foundation
struct VkDescriptorPoolSize
```

Fields:

- `Type i32 = 0`
- `DescriptorCount u32 = 0`

#### `VkDescriptorSetAllocateInfo`

```foundation
struct VkDescriptorSetAllocateInfo
```

Fields:

- `SType i32 = 34`
- `PNext usize = 0`
- `DescriptorPool u64 = 0`
- `DescriptorSetCount u32 = 0`
- `PSetLayouts usize = 0`

#### `VkDescriptorSetLayoutBinding`

```foundation
struct VkDescriptorSetLayoutBinding
```

Fields:

- `Binding u32 = 0`
- `DescriptorType i32 = 0`
- `DescriptorCount u32 = 0`
- `StageFlags u32 = 0`
- `PImmutableSamplers usize = 0`

#### `VkDescriptorSetLayoutBindingFlagsCreateInfo`

```foundation
struct VkDescriptorSetLayoutBindingFlagsCreateInfo
```

Fields:

- `SType i32 = 1000161000`
- `PNext usize = 0`
- `BindingCount u32 = 0`
- `PBindingFlags usize = 0`

#### `VkDescriptorSetLayoutCreateInfo`

```foundation
struct VkDescriptorSetLayoutCreateInfo
```

Fields:

- `SType i32 = 32`
- `PNext usize = 0`
- `Flags u32 = 0`
- `BindingCount u32 = 0`
- `PBindings usize = 0`

#### `VkDeviceCreateInfo`

```foundation
struct VkDeviceCreateInfo
```

Fields:

- `SType i32 = 3`
- `PNext usize = 0`
- `Flags u32 = 0`
- `QueueCreateInfoCount u32 = 0`
- `PQueueCreateInfos usize = 0`
- `EnabledLayerCount u32 = 0`
- `PpEnabledLayerNames usize = 0`
- `EnabledExtensionCount u32 = 0`
- `PpEnabledExtensionNames usize = 0`
- `PEnabledFeatures usize = 0`

#### `VkDeviceQueueCreateInfo`

```foundation
struct VkDeviceQueueCreateInfo
```

Fields:

- `SType i32 = 2`
- `PNext usize = 0`
- `Flags u32 = 0`
- `QueueFamilyIndex u32 = 0`
- `QueueCount u32 = 0`
- `PQueuePriorities usize = 0`

#### `VkDrawIndexedIndirectCommand`

```foundation
struct VkDrawIndexedIndirectCommand
```

Fields:

- `IndexCount u32 = 0`
- `InstanceCount u32 = 0`
- `FirstIndex u32 = 0`
- `VertexOffset i32 = 0`
- `FirstInstance u32 = 0`

#### `VkExtent2D`

```foundation
struct VkExtent2D
```

Fields:

- `Width u32 = 0`
- `Height u32 = 0`

#### `VkExtent3D`

```foundation
struct VkExtent3D
```

Fields:

- `Width u32 = 0`
- `Height u32 = 0`
- `Depth u32 = 0`

#### `VkFenceCreateInfo`

```foundation
struct VkFenceCreateInfo
```

Fields:

- `SType i32 = 8`
- `PNext usize = 0`
- `Flags u32 = 0`

#### `VkGraphicsPipelineCreateInfo`

```foundation
struct VkGraphicsPipelineCreateInfo
```

Fields:

- `SType i32 = 28`
- `PNext usize = 0`
- `Flags u32 = 0`
- `StageCount u32 = 0`
- `PStages usize = 0`
- `PVertexInputState usize = 0`
- `PInputAssemblyState usize = 0`
- `PTessellationState usize = 0`
- `PViewportState usize = 0`
- `PRasterizationState usize = 0`
- `PMultisampleState usize = 0`
- `PDepthStencilState usize = 0`
- `PColorBlendState usize = 0`
- `PDynamicState usize = 0`
- `Layout u64 = 0`
- `RenderPass u64 = 0`
- `Subpass u32 = 0`
- `BasePipelineHandle u64 = 0`
- `BasePipelineIndex i32 = 0`

#### `VkImageBlit`

```foundation
struct VkImageBlit
```

Fields:

- `SrcSubresource VkImageSubresourceLayers = VkImageSubresourceLayers {}`
- `SrcOffsets [2]VkOffset3D = [VkOffset3D {}, VkOffset3D {}]`
- `DstSubresource VkImageSubresourceLayers = VkImageSubresourceLayers {}`
- `DstOffsets [2]VkOffset3D = [VkOffset3D {}, VkOffset3D {}]`

#### `VkImageCreateInfo`

```foundation
struct VkImageCreateInfo
```

Fields:

- `SType i32 = 14`
- `PNext usize = 0`
- `Flags u32 = 0`
- `ImageType i32 = 0`
- `Format i32 = 0`
- `Extent VkExtent3D = VkExtent3D {}`
- `MipLevels u32 = 0`
- `ArrayLayers u32 = 0`
- `Samples i32 = 0`
- `Tiling i32 = 0`
- `Usage u32 = 0`
- `SharingMode i32 = 0`
- `QueueFamilyIndexCount u32 = 0`
- `PQueueFamilyIndices usize = 0`
- `InitialLayout i32 = 0`

#### `VkImageMemoryBarrier2`

```foundation
struct VkImageMemoryBarrier2
```

Fields:

- `SType i32 = 1000314002`
- `PNext usize = 0`
- `SrcStageMask u64 = 0`
- `SrcAccessMask u64 = 0`
- `DstStageMask u64 = 0`
- `DstAccessMask u64 = 0`
- `OldLayout i32 = 0`
- `NewLayout i32 = 0`
- `SrcQueueFamilyIndex u32 = 0`
- `DstQueueFamilyIndex u32 = 0`
- `Image u64 = 0`
- `SubresourceRange VkImageSubresourceRange = VkImageSubresourceRange {}`

#### `VkImageSubresourceLayers`

```foundation
struct VkImageSubresourceLayers
```

Fields:

- `AspectMask u32 = 0`
- `MipLevel u32 = 0`
- `BaseArrayLayer u32 = 0`
- `LayerCount u32 = 0`

#### `VkImageSubresourceRange`

```foundation
struct VkImageSubresourceRange
```

Fields:

- `AspectMask u32 = 0`
- `BaseMipLevel u32 = 0`
- `LevelCount u32 = 0`
- `BaseArrayLayer u32 = 0`
- `LayerCount u32 = 0`

#### `VkImageViewCreateInfo`

```foundation
struct VkImageViewCreateInfo
```

Fields:

- `SType i32 = 15`
- `PNext usize = 0`
- `Flags u32 = 0`
- `Image u64 = 0`
- `ViewType i32 = 0`
- `Format i32 = 0`
- `Components VkComponentMapping = VkComponentMapping {}`
- `SubresourceRange VkImageSubresourceRange = VkImageSubresourceRange {}`

#### `VkInstanceCreateInfo`

```foundation
struct VkInstanceCreateInfo
```

Fields:

- `SType i32 = 1`
- `PNext usize = 0`
- `Flags u32 = 0`
- `PApplicationInfo usize = 0`
- `EnabledLayerCount u32 = 0`
- `PpEnabledLayerNames usize = 0`
- `EnabledExtensionCount u32 = 0`
- `PpEnabledExtensionNames usize = 0`

#### `VkMemoryAllocateInfo`

```foundation
struct VkMemoryAllocateInfo
```

Fields:

- `SType i32 = 5`
- `PNext usize = 0`
- `AllocationSize u64 = 0`
- `MemoryTypeIndex u32 = 0`

#### `VkMemoryBarrier2`

```foundation
struct VkMemoryBarrier2
```

Fields:

- `SType i32 = 1000314000`
- `PNext usize = 0`
- `SrcStageMask u64 = 0`
- `SrcAccessMask u64 = 0`
- `DstStageMask u64 = 0`
- `DstAccessMask u64 = 0`

#### `VkMemoryHeap`

```foundation
struct VkMemoryHeap
```

Fields:

- `Size u64 = 0`
- `Flags u32 = 0`

#### `VkMemoryRequirements`

```foundation
struct VkMemoryRequirements
```

Fields:

- `Size u64 = 0`
- `Alignment u64 = 0`
- `MemoryTypeBits u32 = 0`

#### `VkMemoryType`

```foundation
struct VkMemoryType
```

Fields:

- `PropertyFlags u32 = 0`
- `HeapIndex u32 = 0`

#### `VkOffset2D`

```foundation
struct VkOffset2D
```

Fields:

- `X i32 = 0`
- `Y i32 = 0`

#### `VkOffset3D`

```foundation
struct VkOffset3D
```

Fields:

- `X i32 = 0`
- `Y i32 = 0`
- `Z i32 = 0`

#### `VkPhysicalDeviceFeatures`

```foundation
struct VkPhysicalDeviceFeatures
```

Fields:

- `RobustBufferAccess u32 = 0`
- `FullDrawIndexUint32 u32 = 0`
- `ImageCubeArray u32 = 0`
- `IndependentBlend u32 = 0`
- `GeometryShader u32 = 0`
- `TessellationShader u32 = 0`
- `SampleRateShading u32 = 0`
- `DualSrcBlend u32 = 0`
- `LogicOp u32 = 0`
- `MultiDrawIndirect u32 = 0`
- `DrawIndirectFirstInstance u32 = 0`
- `DepthClamp u32 = 0`
- `DepthBiasClamp u32 = 0`
- `FillModeNonSolid u32 = 0`
- `DepthBounds u32 = 0`
- `WideLines u32 = 0`
- `LargePoints u32 = 0`
- `AlphaToOne u32 = 0`
- `MultiViewport u32 = 0`
- `SamplerAnisotropy u32 = 0`
- `TextureCompressionETC2 u32 = 0`
- `TextureCompressionASTC_LDR u32 = 0`
- `TextureCompressionBC u32 = 0`
- `OcclusionQueryPrecise u32 = 0`
- `PipelineStatisticsQuery u32 = 0`
- `VertexPipelineStoresAndAtomics u32 = 0`
- `FragmentStoresAndAtomics u32 = 0`
- `ShaderTessellationAndGeometryPointSize u32 = 0`
- `ShaderImageGatherExtended u32 = 0`
- `ShaderStorageImageExtendedFormats u32 = 0`
- `ShaderStorageImageMultisample u32 = 0`
- `ShaderStorageImageReadWithoutFormat u32 = 0`
- `ShaderStorageImageWriteWithoutFormat u32 = 0`
- `ShaderUniformBufferArrayDynamicIndexing u32 = 0`
- `ShaderSampledImageArrayDynamicIndexing u32 = 0`
- `ShaderStorageBufferArrayDynamicIndexing u32 = 0`
- `ShaderStorageImageArrayDynamicIndexing u32 = 0`
- `ShaderClipDistance u32 = 0`
- `ShaderCullDistance u32 = 0`
- `ShaderFloat64 u32 = 0`
- `ShaderInt64 u32 = 0`
- `ShaderInt16 u32 = 0`
- `ShaderResourceResidency u32 = 0`
- `ShaderResourceMinLod u32 = 0`
- `SparseBinding u32 = 0`
- `SparseResidencyBuffer u32 = 0`
- `SparseResidencyImage2D u32 = 0`
- `SparseResidencyImage3D u32 = 0`
- `SparseResidency2Samples u32 = 0`
- `SparseResidency4Samples u32 = 0`
- `SparseResidency8Samples u32 = 0`
- `SparseResidency16Samples u32 = 0`
- `SparseResidencyAliased u32 = 0`
- `VariableMultisampleRate u32 = 0`
- `InheritedQueries u32 = 0`

#### `VkPhysicalDeviceFeatures2`

```foundation
struct VkPhysicalDeviceFeatures2
```

Fields:

- `SType i32 = 1000059000`
- `PNext usize = 0`
- `Features VkPhysicalDeviceFeatures = VkPhysicalDeviceFeatures {}`

#### `VkPhysicalDeviceLimits`

```foundation
struct VkPhysicalDeviceLimits
```

Fields:

- `MaxImageDimension1D u32 = 0`
- `MaxImageDimension2D u32 = 0`
- `MaxImageDimension3D u32 = 0`
- `MaxImageDimensionCube u32 = 0`
- `MaxImageArrayLayers u32 = 0`
- `MaxTexelBufferElements u32 = 0`
- `MaxUniformBufferRange u32 = 0`
- `MaxStorageBufferRange u32 = 0`
- `MaxPushConstantsSize u32 = 0`
- `MaxMemoryAllocationCount u32 = 0`
- `MaxSamplerAllocationCount u32 = 0`
- `BufferImageGranularity u64 = 0`
- `SparseAddressSpaceSize u64 = 0`
- `MaxBoundDescriptorSets u32 = 0`
- `MaxPerStageDescriptorSamplers u32 = 0`
- `MaxPerStageDescriptorUniformBuffers u32 = 0`
- `MaxPerStageDescriptorStorageBuffers u32 = 0`
- `MaxPerStageDescriptorSampledImages u32 = 0`
- `MaxPerStageDescriptorStorageImages u32 = 0`
- `MaxPerStageDescriptorInputAttachments u32 = 0`
- `MaxPerStageResources u32 = 0`
- `MaxDescriptorSetSamplers u32 = 0`
- `MaxDescriptorSetUniformBuffers u32 = 0`
- `MaxDescriptorSetUniformBuffersDynamic u32 = 0`
- `MaxDescriptorSetStorageBuffers u32 = 0`
- `MaxDescriptorSetStorageBuffersDynamic u32 = 0`
- `MaxDescriptorSetSampledImages u32 = 0`
- `MaxDescriptorSetStorageImages u32 = 0`
- `MaxDescriptorSetInputAttachments u32 = 0`
- `MaxVertexInputAttributes u32 = 0`
- `MaxVertexInputBindings u32 = 0`
- `MaxVertexInputAttributeOffset u32 = 0`
- `MaxVertexInputBindingStride u32 = 0`
- `MaxVertexOutputComponents u32 = 0`
- `MaxTessellationGenerationLevel u32 = 0`
- `MaxTessellationPatchSize u32 = 0`
- `MaxTessellationControlPerVertexInputComponents u32 = 0`
- `MaxTessellationControlPerVertexOutputComponents u32 = 0`
- `MaxTessellationControlPerPatchOutputComponents u32 = 0`
- `MaxTessellationControlTotalOutputComponents u32 = 0`
- `MaxTessellationEvaluationInputComponents u32 = 0`
- `MaxTessellationEvaluationOutputComponents u32 = 0`
- `MaxGeometryShaderInvocations u32 = 0`
- `MaxGeometryInputComponents u32 = 0`
- `MaxGeometryOutputComponents u32 = 0`
- `MaxGeometryOutputVertices u32 = 0`
- `MaxGeometryTotalOutputComponents u32 = 0`
- `MaxFragmentInputComponents u32 = 0`
- `MaxFragmentOutputAttachments u32 = 0`
- `MaxFragmentDualSrcAttachments u32 = 0`
- `MaxFragmentCombinedOutputResources u32 = 0`
- `MaxComputeSharedMemorySize u32 = 0`
- `MaxComputeWorkGroupCount [3]u32 = [0, 0, 0]`
- `MaxComputeWorkGroupInvocations u32 = 0`
- `MaxComputeWorkGroupSize [3]u32 = [0, 0, 0]`
- `SubPixelPrecisionBits u32 = 0`
- `SubTexelPrecisionBits u32 = 0`
- `MipmapPrecisionBits u32 = 0`
- `MaxDrawIndexedIndexValue u32 = 0`
- `MaxDrawIndirectCount u32 = 0`
- `MaxSamplerLodBias f32 = 0.0`
- `MaxSamplerAnisotropy f32 = 0.0`
- `MaxViewports u32 = 0`
- `MaxViewportDimensions [2]u32 = [0, 0]`
- `ViewportBoundsRange [2]f32 = [0.0, 0.0]`
- `ViewportSubPixelBits u32 = 0`
- `MinMemoryMapAlignment usize = 0`
- `MinTexelBufferOffsetAlignment u64 = 0`
- `MinUniformBufferOffsetAlignment u64 = 0`
- `MinStorageBufferOffsetAlignment u64 = 0`
- `MinTexelOffset i32 = 0`
- `MaxTexelOffset u32 = 0`
- `MinTexelGatherOffset i32 = 0`
- `MaxTexelGatherOffset u32 = 0`
- `MinInterpolationOffset f32 = 0.0`
- `MaxInterpolationOffset f32 = 0.0`
- `SubPixelInterpolationOffsetBits u32 = 0`
- `MaxFramebufferWidth u32 = 0`
- `MaxFramebufferHeight u32 = 0`
- `MaxFramebufferLayers u32 = 0`
- `FramebufferColorSampleCounts u32 = 0`
- `FramebufferDepthSampleCounts u32 = 0`
- `FramebufferStencilSampleCounts u32 = 0`
- `FramebufferNoAttachmentsSampleCounts u32 = 0`
- `MaxColorAttachments u32 = 0`
- `SampledImageColorSampleCounts u32 = 0`
- `SampledImageIntegerSampleCounts u32 = 0`
- `SampledImageDepthSampleCounts u32 = 0`
- `SampledImageStencilSampleCounts u32 = 0`
- `StorageImageSampleCounts u32 = 0`
- `MaxSampleMaskWords u32 = 0`
- `TimestampComputeAndGraphics u32 = 0`
- `TimestampPeriod f32 = 0.0`
- `MaxClipDistances u32 = 0`
- `MaxCullDistances u32 = 0`
- `MaxCombinedClipAndCullDistances u32 = 0`
- `DiscreteQueuePriorities u32 = 0`
- `PointSizeRange [2]f32 = [0.0, 0.0]`
- `LineWidthRange [2]f32 = [0.0, 0.0]`
- `PointSizeGranularity f32 = 0.0`
- `LineWidthGranularity f32 = 0.0`
- `StrictLines u32 = 0`
- `StandardSampleLocations u32 = 0`
- `OptimalBufferCopyOffsetAlignment u64 = 0`
- `OptimalBufferCopyRowPitchAlignment u64 = 0`
- `NonCoherentAtomSize u64 = 0`

#### `VkPhysicalDeviceMemoryProperties`

```foundation
struct VkPhysicalDeviceMemoryProperties
```

Fields:

- `MemoryTypeCount u32 = 0`
- `MemoryTypes [32]VkMemoryType`
- `MemoryHeapCount u32 = 0`
- `MemoryHeaps [16]VkMemoryHeap`

#### `VkPhysicalDeviceProperties`

```foundation
struct VkPhysicalDeviceProperties
```

Fields:

- `ApiVersion u32 = 0`
- `DriverVersion u32 = 0`
- `VendorID u32 = 0`
- `DeviceID u32 = 0`
- `DeviceType i32 = 0`
- `DeviceName [256]u8`
- `PipelineCacheUUID [16]u8`
- `Limits VkPhysicalDeviceLimits = VkPhysicalDeviceLimits {}`
- `SparseProperties VkPhysicalDeviceSparseProperties = VkPhysicalDeviceSparseProperties {}`

#### `VkPhysicalDeviceSparseProperties`

```foundation
struct VkPhysicalDeviceSparseProperties
```

Fields:

- `ResidencyStandard2DBlockShape u32 = 0`
- `ResidencyStandard2DMultisampleBlockShape u32 = 0`
- `ResidencyStandard3DBlockShape u32 = 0`
- `ResidencyAlignedMipSize u32 = 0`
- `ResidencyNonResidentStrict u32 = 0`

#### `VkPhysicalDeviceVulkan12Features`

```foundation
struct VkPhysicalDeviceVulkan12Features
```

Fields:

- `SType i32 = 51`
- `PNext usize = 0`
- `SamplerMirrorClampToEdge u32 = 0`
- `DrawIndirectCount u32 = 0`
- `StorageBuffer8BitAccess u32 = 0`
- `UniformAndStorageBuffer8BitAccess u32 = 0`
- `StoragePushConstant8 u32 = 0`
- `ShaderBufferInt64Atomics u32 = 0`
- `ShaderSharedInt64Atomics u32 = 0`
- `ShaderFloat16 u32 = 0`
- `ShaderInt8 u32 = 0`
- `DescriptorIndexing u32 = 0`
- `ShaderInputAttachmentArrayDynamicIndexing u32 = 0`
- `ShaderUniformTexelBufferArrayDynamicIndexing u32 = 0`
- `ShaderStorageTexelBufferArrayDynamicIndexing u32 = 0`
- `ShaderUniformBufferArrayNonUniformIndexing u32 = 0`
- `ShaderSampledImageArrayNonUniformIndexing u32 = 0`
- `ShaderStorageBufferArrayNonUniformIndexing u32 = 0`
- `ShaderStorageImageArrayNonUniformIndexing u32 = 0`
- `ShaderInputAttachmentArrayNonUniformIndexing u32 = 0`
- `ShaderUniformTexelBufferArrayNonUniformIndexing u32 = 0`
- `ShaderStorageTexelBufferArrayNonUniformIndexing u32 = 0`
- `DescriptorBindingUniformBufferUpdateAfterBind u32 = 0`
- `DescriptorBindingSampledImageUpdateAfterBind u32 = 0`
- `DescriptorBindingStorageImageUpdateAfterBind u32 = 0`
- `DescriptorBindingStorageBufferUpdateAfterBind u32 = 0`
- `DescriptorBindingUniformTexelBufferUpdateAfterBind u32 = 0`
- `DescriptorBindingStorageTexelBufferUpdateAfterBind u32 = 0`
- `DescriptorBindingUpdateUnusedWhilePending u32 = 0`
- `DescriptorBindingPartiallyBound u32 = 0`
- `DescriptorBindingVariableDescriptorCount u32 = 0`
- `RuntimeDescriptorArray u32 = 0`
- `SamplerFilterMinmax u32 = 0`
- `ScalarBlockLayout u32 = 0`
- `ImagelessFramebuffer u32 = 0`
- `UniformBufferStandardLayout u32 = 0`
- `ShaderSubgroupExtendedTypes u32 = 0`
- `SeparateDepthStencilLayouts u32 = 0`
- `HostQueryReset u32 = 0`
- `TimelineSemaphore u32 = 0`
- `BufferDeviceAddress u32 = 0`
- `BufferDeviceAddressCaptureReplay u32 = 0`
- `BufferDeviceAddressMultiDevice u32 = 0`
- `VulkanMemoryModel u32 = 0`
- `VulkanMemoryModelDeviceScope u32 = 0`
- `VulkanMemoryModelAvailabilityVisibilityChains u32 = 0`
- `ShaderOutputViewportIndex u32 = 0`
- `ShaderOutputLayer u32 = 0`
- `SubgroupBroadcastDynamicId u32 = 0`

#### `VkPhysicalDeviceVulkan13Features`

```foundation
struct VkPhysicalDeviceVulkan13Features
```

Fields:

- `SType i32 = 53`
- `PNext usize = 0`
- `RobustImageAccess u32 = 0`
- `InlineUniformBlock u32 = 0`
- `DescriptorBindingInlineUniformBlockUpdateAfterBind u32 = 0`
- `PipelineCreationCacheControl u32 = 0`
- `PrivateData u32 = 0`
- `ShaderDemoteToHelperInvocation u32 = 0`
- `ShaderTerminateInvocation u32 = 0`
- `SubgroupSizeControl u32 = 0`
- `ComputeFullSubgroups u32 = 0`
- `Synchronization2 u32 = 0`
- `TextureCompressionASTC_HDR u32 = 0`
- `ShaderZeroInitializeWorkgroupMemory u32 = 0`
- `DynamicRendering u32 = 0`
- `ShaderIntegerDotProduct u32 = 0`
- `Maintenance4 u32 = 0`

#### `VkPipelineColorBlendAttachmentState`

```foundation
struct VkPipelineColorBlendAttachmentState
```

Fields:

- `BlendEnable u32 = 0`
- `SrcColorBlendFactor i32 = 0`
- `DstColorBlendFactor i32 = 0`
- `ColorBlendOp i32 = 0`
- `SrcAlphaBlendFactor i32 = 0`
- `DstAlphaBlendFactor i32 = 0`
- `AlphaBlendOp i32 = 0`
- `ColorWriteMask u32 = 0`

#### `VkPipelineColorBlendStateCreateInfo`

```foundation
struct VkPipelineColorBlendStateCreateInfo
```

Fields:

- `SType i32 = 26`
- `PNext usize = 0`
- `Flags u32 = 0`
- `LogicOpEnable u32 = 0`
- `LogicOp i32 = 0`
- `AttachmentCount u32 = 0`
- `PAttachments usize = 0`
- `BlendConstants [4]f32 = [0.0, 0.0, 0.0, 0.0]`

#### `VkPipelineDepthStencilStateCreateInfo`

```foundation
struct VkPipelineDepthStencilStateCreateInfo
```

Fields:

- `SType i32 = 25`
- `PNext usize = 0`
- `Flags u32 = 0`
- `DepthTestEnable u32 = 0`
- `DepthWriteEnable u32 = 0`
- `DepthCompareOp i32 = 0`
- `DepthBoundsTestEnable u32 = 0`
- `StencilTestEnable u32 = 0`
- `Front VkStencilOpState = VkStencilOpState {}`
- `Back VkStencilOpState = VkStencilOpState {}`
- `MinDepthBounds f32 = 0.0`
- `MaxDepthBounds f32 = 0.0`

#### `VkPipelineDynamicStateCreateInfo`

```foundation
struct VkPipelineDynamicStateCreateInfo
```

Fields:

- `SType i32 = 27`
- `PNext usize = 0`
- `Flags u32 = 0`
- `DynamicStateCount u32 = 0`
- `PDynamicStates usize = 0`

#### `VkPipelineInputAssemblyStateCreateInfo`

```foundation
struct VkPipelineInputAssemblyStateCreateInfo
```

Fields:

- `SType i32 = 20`
- `PNext usize = 0`
- `Flags u32 = 0`
- `Topology i32 = 0`
- `PrimitiveRestartEnable u32 = 0`

#### `VkPipelineLayoutCreateInfo`

```foundation
struct VkPipelineLayoutCreateInfo
```

Fields:

- `SType i32 = 30`
- `PNext usize = 0`
- `Flags u32 = 0`
- `SetLayoutCount u32 = 0`
- `PSetLayouts usize = 0`
- `PushConstantRangeCount u32 = 0`
- `PPushConstantRanges usize = 0`

#### `VkPipelineMultisampleStateCreateInfo`

```foundation
struct VkPipelineMultisampleStateCreateInfo
```

Fields:

- `SType i32 = 24`
- `PNext usize = 0`
- `Flags u32 = 0`
- `RasterizationSamples i32 = 0`
- `SampleShadingEnable u32 = 0`
- `MinSampleShading f32 = 0.0`
- `PSampleMask usize = 0`
- `AlphaToCoverageEnable u32 = 0`
- `AlphaToOneEnable u32 = 0`

#### `VkPipelineRasterizationStateCreateInfo`

```foundation
struct VkPipelineRasterizationStateCreateInfo
```

Fields:

- `SType i32 = 23`
- `PNext usize = 0`
- `Flags u32 = 0`
- `DepthClampEnable u32 = 0`
- `RasterizerDiscardEnable u32 = 0`
- `PolygonMode i32 = 0`
- `CullMode u32 = 0`
- `FrontFace i32 = 0`
- `DepthBiasEnable u32 = 0`
- `DepthBiasConstantFactor f32 = 0.0`
- `DepthBiasClamp f32 = 0.0`
- `DepthBiasSlopeFactor f32 = 0.0`
- `LineWidth f32 = 0.0`

#### `VkPipelineRenderingCreateInfo`

```foundation
struct VkPipelineRenderingCreateInfo
```

Fields:

- `SType i32 = 1000044002`
- `PNext usize = 0`
- `ViewMask u32 = 0`
- `ColorAttachmentCount u32 = 0`
- `PColorAttachmentFormats usize = 0`
- `DepthAttachmentFormat i32 = 0`
- `StencilAttachmentFormat i32 = 0`

#### `VkPipelineShaderStageCreateInfo`

```foundation
struct VkPipelineShaderStageCreateInfo
```

Fields:

- `SType i32 = 18`
- `PNext usize = 0`
- `Flags u32 = 0`
- `Stage i32 = 0`
- `Module u64 = 0`
- `PName usize = 0`
- `PSpecializationInfo usize = 0`

#### `VkPipelineTessellationStateCreateInfo`

```foundation
struct VkPipelineTessellationStateCreateInfo
```

Fields:

- `SType i32 = 21`
- `PNext usize = 0`
- `Flags u32 = 0`
- `PatchControlPoints u32 = 0`

#### `VkPipelineVertexInputStateCreateInfo`

```foundation
struct VkPipelineVertexInputStateCreateInfo
```

Fields:

- `SType i32 = 19`
- `PNext usize = 0`
- `Flags u32 = 0`
- `VertexBindingDescriptionCount u32 = 0`
- `PVertexBindingDescriptions usize = 0`
- `VertexAttributeDescriptionCount u32 = 0`
- `PVertexAttributeDescriptions usize = 0`

#### `VkPipelineViewportStateCreateInfo`

```foundation
struct VkPipelineViewportStateCreateInfo
```

Fields:

- `SType i32 = 22`
- `PNext usize = 0`
- `Flags u32 = 0`
- `ViewportCount u32 = 0`
- `PViewports usize = 0`
- `ScissorCount u32 = 0`
- `PScissors usize = 0`

#### `VkPresentInfoKHR`

```foundation
struct VkPresentInfoKHR
```

Fields:

- `SType i32 = 1000001001`
- `PNext usize = 0`
- `WaitSemaphoreCount u32 = 0`
- `PWaitSemaphores usize = 0`
- `SwapchainCount u32 = 0`
- `PSwapchains usize = 0`
- `PImageIndices usize = 0`
- `PResults usize = 0`

#### `VkPushConstantRange`

```foundation
struct VkPushConstantRange
```

Fields:

- `StageFlags u32 = 0`
- `Offset u32 = 0`
- `Size u32 = 0`

#### `VkQueryPoolCreateInfo`

```foundation
struct VkQueryPoolCreateInfo
```

Fields:

- `SType i32 = 11`
- `PNext usize = 0`
- `Flags u32 = 0`
- `QueryType i32 = 0`
- `QueryCount u32 = 0`
- `PipelineStatistics u32 = 0`

#### `VkQueueFamilyProperties`

```foundation
struct VkQueueFamilyProperties
```

Fields:

- `QueueFlags u32 = 0`
- `QueueCount u32 = 0`
- `TimestampValidBits u32 = 0`
- `MinImageTransferGranularity VkExtent3D = VkExtent3D {}`

#### `VkRect2D`

```foundation
struct VkRect2D
```

Fields:

- `Offset VkOffset2D = VkOffset2D {}`
- `Extent VkExtent2D = VkExtent2D {}`

#### `VkRenderingAttachmentInfo`

```foundation
struct VkRenderingAttachmentInfo
```

Fields:

- `SType i32 = 1000044001`
- `PNext usize = 0`
- `ImageView u64 = 0`
- `ImageLayout i32 = 0`
- `ResolveMode i32 = 0`
- `ResolveImageView u64 = 0`
- `ResolveImageLayout i32 = 0`
- `LoadOp i32 = 0`
- `StoreOp i32 = 0`
- `ClearValue [4]u32 = [0, 0, 0, 0]`

#### `VkRenderingInfo`

```foundation
struct VkRenderingInfo
```

Fields:

- `SType i32 = 1000044000`
- `PNext usize = 0`
- `Flags u32 = 0`
- `RenderArea VkRect2D = VkRect2D {}`
- `LayerCount u32 = 0`
- `ViewMask u32 = 0`
- `ColorAttachmentCount u32 = 0`
- `PColorAttachments usize = 0`
- `PDepthAttachment usize = 0`
- `PStencilAttachment usize = 0`

#### `VkSamplerCreateInfo`

```foundation
struct VkSamplerCreateInfo
```

Fields:

- `SType i32 = 31`
- `PNext usize = 0`
- `Flags u32 = 0`
- `MagFilter i32 = 0`
- `MinFilter i32 = 0`
- `MipmapMode i32 = 0`
- `AddressModeU i32 = 0`
- `AddressModeV i32 = 0`
- `AddressModeW i32 = 0`
- `MipLodBias f32 = 0.0`
- `AnisotropyEnable u32 = 0`
- `MaxAnisotropy f32 = 0.0`
- `CompareEnable u32 = 0`
- `CompareOp i32 = 0`
- `MinLod f32 = 0.0`
- `MaxLod f32 = 0.0`
- `BorderColor i32 = 0`
- `UnnormalizedCoordinates u32 = 0`

#### `VkSemaphoreCreateInfo`

```foundation
struct VkSemaphoreCreateInfo
```

Fields:

- `SType i32 = 9`
- `PNext usize = 0`
- `Flags u32 = 0`

#### `VkSemaphoreSubmitInfo`

```foundation
struct VkSemaphoreSubmitInfo
```

Fields:

- `SType i32 = 1000314005`
- `PNext usize = 0`
- `Semaphore u64 = 0`
- `Value u64 = 0`
- `StageMask u64 = 0`
- `DeviceIndex u32 = 0`

#### `VkShaderModuleCreateInfo`

```foundation
struct VkShaderModuleCreateInfo
```

Fields:

- `SType i32 = 16`
- `PNext usize = 0`
- `Flags u32 = 0`
- `CodeSize usize = 0`
- `PCode usize = 0`

#### `VkSpecializationInfo`

```foundation
struct VkSpecializationInfo
```

Fields:

- `MapEntryCount u32 = 0`
- `PMapEntries usize = 0`
- `DataSize usize = 0`
- `PData usize = 0`

#### `VkSpecializationMapEntry`

```foundation
struct VkSpecializationMapEntry
```

Fields:

- `ConstantID u32 = 0`
- `Offset u32 = 0`
- `Size usize = 0`

#### `VkStencilOpState`

```foundation
struct VkStencilOpState
```

Fields:

- `FailOp i32 = 0`
- `PassOp i32 = 0`
- `DepthFailOp i32 = 0`
- `CompareOp i32 = 0`
- `CompareMask u32 = 0`
- `WriteMask u32 = 0`
- `Reference u32 = 0`

#### `VkSubmitInfo2`

```foundation
struct VkSubmitInfo2
```

Fields:

- `SType i32 = 1000314004`
- `PNext usize = 0`
- `Flags u32 = 0`
- `WaitSemaphoreInfoCount u32 = 0`
- `PWaitSemaphoreInfos usize = 0`
- `CommandBufferInfoCount u32 = 0`
- `PCommandBufferInfos usize = 0`
- `SignalSemaphoreInfoCount u32 = 0`
- `PSignalSemaphoreInfos usize = 0`

#### `VkSurfaceCapabilitiesKHR`

```foundation
struct VkSurfaceCapabilitiesKHR
```

Fields:

- `MinImageCount u32 = 0`
- `MaxImageCount u32 = 0`
- `CurrentExtent VkExtent2D = VkExtent2D {}`
- `MinImageExtent VkExtent2D = VkExtent2D {}`
- `MaxImageExtent VkExtent2D = VkExtent2D {}`
- `MaxImageArrayLayers u32 = 0`
- `SupportedTransforms u32 = 0`
- `CurrentTransform i32 = 0`
- `SupportedCompositeAlpha u32 = 0`
- `SupportedUsageFlags u32 = 0`

#### `VkSurfaceFormatKHR`

```foundation
struct VkSurfaceFormatKHR
```

Fields:

- `Format i32 = 0`
- `ColorSpace i32 = 0`

#### `VkSwapchainCreateInfoKHR`

```foundation
struct VkSwapchainCreateInfoKHR
```

Fields:

- `SType i32 = 1000001000`
- `PNext usize = 0`
- `Flags u32 = 0`
- `Surface u64 = 0`
- `MinImageCount u32 = 0`
- `ImageFormat i32 = 0`
- `ImageColorSpace i32 = 0`
- `ImageExtent VkExtent2D = VkExtent2D {}`
- `ImageArrayLayers u32 = 0`
- `ImageUsage u32 = 0`
- `ImageSharingMode i32 = 0`
- `QueueFamilyIndexCount u32 = 0`
- `PQueueFamilyIndices usize = 0`
- `PreTransform i32 = 0`
- `CompositeAlpha i32 = 0`
- `PresentMode i32 = 0`
- `Clipped u32 = 0`
- `OldSwapchain u64 = 0`

#### `VkVertexInputAttributeDescription`

```foundation
struct VkVertexInputAttributeDescription
```

Fields:

- `Location u32 = 0`
- `Binding u32 = 0`
- `Format i32 = 0`
- `Offset u32 = 0`

#### `VkVertexInputBindingDescription`

```foundation
struct VkVertexInputBindingDescription
```

Fields:

- `Binding u32 = 0`
- `Stride u32 = 0`
- `InputRate i32 = 0`

#### `VkViewport`

```foundation
struct VkViewport
```

Fields:

- `X f32 = 0.0`
- `Y f32 = 0.0`
- `Width f32 = 0.0`
- `Height f32 = 0.0`
- `MinDepth f32 = 0.0`
- `MaxDepth f32 = 0.0`

#### `VkWriteDescriptorSet`

```foundation
struct VkWriteDescriptorSet
```

Fields:

- `SType i32 = 35`
- `PNext usize = 0`
- `DstSet u64 = 0`
- `DstBinding u32 = 0`
- `DstArrayElement u32 = 0`
- `DescriptorCount u32 = 0`
- `DescriptorType i32 = 0`
- `PImageInfo usize = 0`
- `PBufferInfo usize = 0`
- `PTexelBufferView usize = 0`

### Enums

#### `Format`

```foundation
enum Format
```

Variants:

- `Rgba8`
- `Srgb8`
- `Rgba16F`
- `Rgb11F`
- `Rg16F`
- `R16`
- `R32F`
- `R8`
- `Depth`
- `R16F`
- `Bc7Srgb`
- `Bc7`

#### `Load`

```foundation
enum Load
```

Variants:

- `Discard`
- `Keep`
- `Clear`

#### `Shape`

```foundation
enum Shape
```

Variants:

- `Plain`
- `Array`
- `Cube`
- `Volume`

### Functions

#### `MipCount`

```foundation
fn MipCount(width u32, height u32) u32
```

#### `Narrow`

/ Rounds to the nearest single precision value. Results below the normal range become zero.

```foundation
fn Narrow(value f64) f32
```

#### `Open`

```foundation
fn Open(options Options) Result<Device, String>
```

#### `OpenSpeaker`

/ Opens the default output. A system without sound returns a silent speaker.

```foundation
fn OpenSpeaker() Speaker
```

#### `Vacant`

/ Stands in for a device while that is lent out. It has no room for anything, so every use of its tables stops the program, and it needs no Close.

```foundation
fn Vacant() Device
```

#### `Widen`

/ Reads the bits of a single precision number.

```foundation
fn Widen(bits u32) f64
```

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592271;
	b=wmHo/WjSYBRTVZBewBF32ym/W/gO1ljW3JwiofGThp0JdiQyPa+2xc2RYpS1R1pim86H
	 xZ7CUXQkvynXmjx5FxBuXJ59e6+jODrSlsa6DGA62u+vAAaEROkNW1kwBjVioz3q+kTVX
	 CNTkma+Lv0HQHEFo71Z1lU3o2ecQPixLoqLKQ3mD7bdJHVMnBAAJR8DTqahqrR2IGnafJ
	 aiF1SbTQNU2yOv9KKzHKa2avcPo2zymVVZnNywgrRmKweLkYRWFgA1Hg8QCAptsw+ZLCr
	 7yl3f0GwEu0JalHDO2i8btTDOeSqjEfzGU8AqTKXbDvRd2cIIK8Gfm+0/HK5V6k0phg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eaTgEu1tFzHR0bx0x69eCelPwkvnwR8UZ2plWXkASas=;
	b=1gBJCmuGfA56PqiPKhScsp/2Cr5bnuWhCrbyqCaCD1Gc22NXYbxR1FUHjI/5NO0k5/m4
	 DEbbpwrD8I7nY5nke3Wt49oYiRyZvC1PnbKP/6taenqMDQy3BX5F8UINmpSfI7BWqmTQi
	 yS0f+6rAGgq26axhlCXUngZ9yAG3XvvF06R8xU6jdI+kYPuyF8uLecJc50f2v/5MXak+m
	 h3ySiGsuMyyqNtbgovrHiMZ+tCAmifJ/yVgHXGQjvYsq7IIak6YHA94W6UHq8rTTOjvej
	 L2fJeM9uOPclsliEk1YrgLHKoZsorU6lmljZkErOVh2u28CR+exBPjP7aaSBR234wDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxZYuufc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1709A606A32D
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 11:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxZYuufc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121511F000D9;
	Fri, 18 Dec 2026 11:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592270;
	bh=eaTgEu1tFzHR0bx0x69eCelPwkvnwR8UZ2plWXkASas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HxZYuufcIV41lhNF6Kkb70Fwb0LgzDZnRX8ioZQCW9Z9RpXc0/nyfmyj1+sywT4Xo
	 7znHaI4+tcDYY+KPTINKXkHJhX0I/UQZYVyX4M243r+d9mbOXTpYKu021+Jw7ZGPGD
	 8xylZi6lBzdqvUFnO09dHdFxEefJhpB3HK4cMAkd2gmWJh+NKIEhSU/hlzdSWV42Jn
	 GkeBkP4N0XrKy1PSBA1B9FAOuWfJAvsRd+reSV5aiWmqUlcRU/U9HXs/3LIsAn/Hto
	 21DqwyxwMyaGpLfR3fFjACstpGggQhaeEJj0MnuAlAkTfhU2Z1JjWiUi1zKNhLMUOu
	 uIdpDazpdXiew==
Message-ID: <sashiko-outbox-277418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/6] drm: client: add splash client
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Ard Biesheuvel" <ardb@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Helge Deller" <deller@gmx.de>, "Peter Jones" <pjones@redhat.com>
Cc: "Francesco Valla" <francesco@valla.it>, "Jani Nikula" <jani.nikula@linux.intel.com>, "Mario
 Limonciello" <mario.limonciello@amd.com>, "Javier Martinez Canillas" <javierm@redhat.com>, "Jocelyn
 Falempe" <jfalempe@redhat.com>, "Sam Ravnborg" <sam@ravnborg.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, dri-devel@lists.freedesktop.org, linux-efi@vger.kernel.org
In-Reply-To: <20261218105200.1179158-5-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
 <20261218105200.1179158-5-maximpedraza@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:11:09 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] drm/client: unconditional memunmap()/memremap() breaks
  !HAS_IOMEM linking
- [Medium] drm/client: unplugging last display leaves CRTC active and
  old_scanout pinned
- [Medium] drm/client: drm_splash_work() blits and commits after
  background fill fails
- [Medium] drm/client: NULL deref of connector->tile_group in
  drm_splash_tile_group_id()
- [Medium] drm/client: unregister waits on firmware fallback timeout up
  to 60s
- [Medium] drm/client: full-frame vmalloc and per-pixel MMIO writes in
  drm_splash
- [Medium] drm/client: drm_splash_fill_solid_color() fails permanently
  on -ENOSYS flush
- [Medium] drm/client: drm_splash_work() flushes buffers without holding
  DRM master
- [Low] drm/client: drm_splash_init_client() returns -ENODEV on
  krealloc() OOM
- [Low] drm/client: %d format specifier used for unsigned scanout
  dimensions
- [Low] drm/client: drm_splash_blit() writes host-endian pixels to
  system memory
--

commit 27b0621f114586fa83c87e86e25dea848f771fda
Author: Francesco Valla <francesco@valla.it>

drm: client: add splash client

This commit adds an in-kernel DRM splash client capable of displaying a
solid background color, an EFI BGRT image, or a static 24bpp BMP loaded
via the firmware loader.

> diff --git a/drivers/gpu/drm/clients/drm_splash.c b/drivers/gpu/drm/clien=
ts/drm_splash.c
> new file mode 100644
> index 0000000000000..e90e441c820f3
> --- /dev/null
> +++ b/drivers/gpu/drm/clients/drm_splash.c
> @@ -0,0 +1,1049 @@

[ ... ]

> +/* An EDID update can change or free the tile group under mode_config.mu=
tex */
> +static int drm_splash_tile_group_id(struct drm_connector *connector)
> +{
> +	guard(mutex)(&connector->dev->mode_config.mutex);
> +	return connector->has_tile ? connector->tile_group->id : -1;
> +}

[Severity: Medium]
Can this dereference a NULL connector->tile_group?

In drivers/gpu/drm/drm_edid.c, drm_parse_tiled_block() sets
connector->has_tile =3D true before calling drm_mode_create_tile_group(),
and returns early without clearing has_tile if allocation fails.  If
_drm_edid_connector_property_update() also fails before
drm_connector_set_tile_property(), connector->has_tile stays true while
connector->tile_group is NULL, causing a NULL pointer dereference here.
Checking connector->has_tile && connector->tile_group avoids the crash.

[ ... ]

> +static int drm_splash_fill_solid_color(struct drm_client_buffer *buffer,
> +				       u32 color)
> +{
> +	struct drm_client_dev *client =3D buffer->client;
> +	struct drm_framebuffer *fb =3D buffer->fb;
> +	struct drm_rect r =3D DRM_RECT_INIT(0, 0, fb->width, fb->height);
> +	struct iosys_map map;
> +	int ret;
> +
> +	ret =3D drm_client_buffer_vmap_local(buffer, &map);
> +	if (ret) {
> +		drm_err(client->dev, "splash: cannot vmap buffer: %d\n", ret);
> +		return ret;
> +	}
> +
> +	drm_splash_fill(&map, fb->pitches[0], drm_rect_height(&r),
> +			drm_rect_width(&r), fb->format, color);
> +
> +	drm_client_buffer_vunmap_local(buffer);
> +
> +	return drm_client_buffer_flush(buffer, &r);
> +}

[Severity: Medium]
Does propagating drm_client_buffer_flush() here leave scanout->bg_drawn
permanently false on drivers whose .dirty callback returns -ENOSYS?

drm_client_buffer_flush() passes a non-NULL buffer->client->file to
fb->funcs->dirty(), unlike the drm_fbdev helpers which pass NULL.  On
atomic amdgpu, amdgpu_dirtyfb() unconditionally returns -ENOSYS whenever
file is non-NULL, so drm_splash_work() keeps scanout->bg_drawn false and
resets scanout->img_drawn on every subsequent pass (firmware arrival,
restore, resume), repeatedly redrawing the solid background over the live
framebuffer and re-blitting the BMP image while never flushing damage.

[ ... ]

> +		case 16:
> +			for (x =3D 0; x < width; x++, off +=3D 2) {
> +				c =3D drm_draw_color_from_xrgb8888(*src++, format->format);
> +				iosys_map_wr(map, off, u16, c);
> +			}
> +			break;

[ ... ]

> +		case 32:
> +			for (x =3D 0; x < width; x++, off +=3D 4) {
> +				c =3D drm_draw_color_from_xrgb8888(*src++, format->format);
> +				iosys_map_wr(map, off, u32, c);
> +			}
> +			break;

[Severity: Low]
Will 16bpp and 32bpp BMP pixels end up byte-swapped in system-memory
buffers on big-endian hosts?

All formats accepted by drm_draw_can_convert_from_xrgb8888() are
little-endian, and iosys_map_wr() swaps to little-endian on I/O memory
via writew()/writel() but uses WRITE_ONCE() with native host byte order
when map->is_iomem is false.  Converting pixels with
cpu_to_le16()/cpu_to_le32() before writing (as drm_format_helper.c does)
keeps both paths consistent.

[ ... ]

> +	/* First the image upright in XRGB8888, then into the buffer's format */
> +	img =3D kvmalloc_array(bmp_width, bmp_height * sizeof(*img), GFP_KERNEL=
);
> +	if (!img)
> +		return -ENOMEM;
> +	drm_splash_bmp_decode(img, image_data, bmp_pitch, bmp_width, bmp_height,
> +			      bmp_invert_y);

[Severity: Medium]
Can the BMP decode and blit stream one scanline at a time instead of
allocating a full-frame XRGB8888 buffer and issuing per-pixel MMIO writes?

For a 1080p or 4K splash, kvmalloc_array() allocates 8.3 MB to 33.2 MB
per scanout (with vfree() TLB shootdowns) while holding splash->lock.  In
addition, drm_splash_blit() calls out-of-line
drm_draw_color_from_xrgb8888() and iosys_map_wr() for every pixel, and
drm_splash_fill_solid_color() likewise fills pixel-by-pixel via
iosys_map_wr() even for color 0.  On I/O-memory framebuffers such as
simpledrm or PCI VRAM, each iosys_map_wr() emits a write barrier (for
example dma_wmb() on arm64) and breaks write-combining bursts, adding
boot-to-splash latency.  Converting one scanline into a small buffer and
copying it with iosys_map_memcpy_to() (like __drm_fb_xfrm_toio()) avoids
both the large allocation and the per-pixel barriers.

[ ... ]

> +/* At unregister, once nothing else can use the image */
> +static void drm_splash_image_cleanup(struct drm_splash *splash)
> +{
> +	memunmap(splash->map_data);
> +	splash->map_data =3D NULL;
> +	release_firmware(splash->fw);
> +	splash->fw =3D NULL;
> +}

[Severity: Medium]
Does this unconditional memunmap() break linking when CONFIG_HAS_IOMEM is
disabled?

memremap() and memunmap() are only compiled into kernel/iomem.o under
CONFIG_HAS_IOMEM and have no stubs in include/linux/io.h.  On
configurations with CONFIG_HAS_DMA=3Dy and CONFIG_HAS_IOMEM=3Dn (such as s3=
90
with CONFIG_PCI=3Dn), virtual drivers like DRM_VKMS can select
DRM_CLIENT_SELECTION and enable DRM_CLIENT_SPLASH without HAS_IOMEM,
causing an undefined reference to memunmap (and memremap in
drm_splash_bgrt_load(), which is also outside an
#if IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_BGRT) guard).  Guarding both
BGRT mapping paths with #if IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_BGRT)
avoids referencing iomem symbols when BGRT is disabled.

[ ... ]

> +	/* A restore commits even with no scanouts: it switches the outputs off=
 */
> +	if (!splash->n_scanout && !restore)
> +		return;

[Severity: Medium]
When the last connected display is unplugged, does returning early here
leave the CRTC active and splash->old_scanout pinned indefinitely?

In drm_splash_rebuild(), unplugging the last display moves the active
buffers into splash->old_scanout and clears client->modesets, then
drm_splash_init_client() returns -ENODEV with splash->n_scanout =3D=3D 0.
Because restore is false, drm_splash_work() exits here without calling
drm_splash_commit(), which is the only non-unregister path that turns the
CRTC off and frees splash->old_scanout.  Distinguishing -ENODEV from
transient allocation failures so drm_splash_work() still commits the off
state would release the old scanout buffers when all displays are gone.

[ ... ]

> +		if (!scanout->bg_drawn) {
> +			u32 rgb =3D CONFIG_DRM_CLIENT_SPLASH_BACKGROUND_COLOR;
> +			u32 color =3D drm_draw_color_from_xrgb8888(rgb, scanout->format);
> +
> +			/* Only success marks it done: a later pass retries */
> +			ret =3D drm_splash_fill_solid_color(scanout->buffer, color);
> +			scanout->bg_drawn =3D !ret;
> +			/* The fill covers the image too */
> +			scanout->img_drawn =3D false;
> +		}
> +
> +		if (img_loaded && !scanout->img_drawn) {
> +			/*
> +			 * A failure leaves the background alone. Only a lack of
> +			 * memory can go away: anything else, the image or where
> +			 * it goes, would fail the same way on every pass.
> +			 */
> +			ret =3D drm_splash_bmp_to_scanout(splash, scanout, img_data,
> +							img_data_len);
> +			scanout->img_drawn =3D ret !=3D -ENOMEM;
> +		}

[Severity: Medium]
Can drm_splash_fill_solid_color() and drm_splash_bmp_to_scanout() invoke
fb->funcs->dirty() while a userspace compositor holds DRM master?

Both helpers call drm_client_buffer_flush() before drm_splash_commit()
checks master ownership.  If userspace acquires DRM master before
drm_splash_work() or drm_splash_fw_callback() runs, driver .dirty()
callbacks such as omap_framebuffer_dirty() or drm_atomic_helper_dirtyfb()
will still flush CRTCs or submit atomic commits without holding DRM
master.  In addition, because drm_splash_bmp_to_scanout() returns
drm_client_buffer_flush() directly, a transient non-ENOMEM flush error
such as -EBUSY or -EIO marks scanout->img_drawn true and drops the retry.

> +	}
> +
> +	/*
> +	 * With another master, the display is not the splash's to show; the
> +	 * buffers stay drawn for when restore hands it back.
> +	 */
> +	ret =3D drm_splash_commit(splash, force);

[Severity: Medium]
Should drm_splash_work() skip blitting the BMP and committing when
drm_splash_fill_solid_color() fails?

Right now, if drm_splash_fill_solid_color() fails (for example on a
transient drm_client_buffer_vmap_local() error), scanout->bg_drawn stays
false, but the loop still runs drm_splash_bmp_to_scanout() over an
undrawn background and still calls drm_splash_commit().  That puts the
unfilled framebuffer on screen and deletes splash->old_scanout, with
nothing requeuing the work to retry if no firmware request is pending.

[ ... ]

> +		tmp =3D krealloc(splash->scanout,
> +			       (splash->n_scanout + 1) * sizeof(*splash->scanout),
> +			       GFP_KERNEL);
> +		if (!tmp) {
> +			drm_warn(client->dev,
> +				 "splash: can't reallocate the scanout array\n");
> +			break;
> +		}

[Severity: Low]
Should this set err =3D -ENOMEM before breaking out?  When krealloc() fails
on the first usable modeset, fb_count is 0 so drm_splash_init_client()
returns the initial -ENODEV, causing drm_splash_rebuild() to log a debug
"no usable modeset" message instead of an init error.

[ ... ]

> +			drm_warn(client->dev,
> +				 "splash: can't create dumb buffer %d %d %p4cc: %pe\n",
> +				 scanout->width, scanout->height, &scanout->format,
> +				 buffer);
> +			continue;
> +		}
> +
> +		drm_dbg(client->dev, "splash: created dumb buffer %d %d %p4cc\n",
> +			scanout->width, scanout->height, &scanout->format);

[Severity: Low]
scanout->width and scanout->height are unsigned int, so these format
strings should use %u instead of %d.

[ ... ]

> +	if (splash->fw_requested) {
> +		wait_for_completion(&splash->fw_done);
> +		cancel_work_sync(&splash->work);
> +	}

[Severity: Medium]
Can this stall early boot for up to 60 seconds during sysfb-to-native GPU
handover?

drm_splash_fw_request() calls request_firmware_nowait() without
FW_OPT_NOFALLBACK_SYSFS.  With CONFIG_FW_LOADER_USER_HELPER_FALLBACK=3Dy
and the BMP absent from built-in firmware and initramfs, evicting
simpledrm or efidrm via aperture_detach_devices() calls
drm_splash_client_unregister() while holding apertures_lock and
dev->clientlist_mutex, blocking here for the 60-second sysfs fallback
timeout before userspace can start to answer the uevent.  Using
request_firmware_direct() from the worker (or refcounting the callback
context) avoids blocking unregister on the fallback timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218105200.1179=
158-1-maximpedraza@gmail.com?part=3D4

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259738;
	b=QmD81SU9Xg1MVHypQoEY4poVKincSl88+mh+RFJH5o0m/EBycFWiBxkvkfcqOH4z3zK8
	 xI7HAbf/UH/2uQiJFfNfKpzMvAC7iyvOtKIFGIf40OAqrIXMGbPKIjCPblYohfEegzhyp
	 IMC6eW7oDigvdVRbk38ZToxnA0QZ9kEEXdj53aI8POdRhVCPPNVk9cjAzkSSwD//9kGVT
	 y43jt/gNRephzYGyrJZEJDoHiM9KfySMazWNlPdx5g/WVfgpJzYQyYRoezruLpM4YDgNz
	 QrY2AQcRbZ037/nHYyShmXktHT1pWalQXMJvhVxmbssoIpe9G2YPMasoBL+nh1AsSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vVLsx9r4/UFqHsgwehPTYLiI4yywllg+fSjsK+FkxDI=;
	b=iPpNKZsso/wVpNWgSW22uiCo8fmSbwEaSK28S+brnOyi7tUjyVrqqI4CLqiMpOnOM6Gv
	 ctkd7OTmSijp7mJyM/rGG0z8nzNTGLUxgKZkLdGvweYj2szPiQrUp+jQKCi/QAzTMZcPF
	 uYKqvyBfeiE4xKqIhgtKT0WV6jrfENuLbthrzzd9PogvFWCXBHIEqFd3ikk6/KLJCm2tb
	 E3A1bBkKZGJW+Lr/nS6Uef5HW/KyblUwZGXmjYVUaey1bxfPEUX8ApfELvE8gBZbkPW0w
	 raXryVTnTqFIzrnYKvCzW1i6rCypUyqcBsduiVK/HBg7vU/pjdcNsE5xFEV86xqDTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mevu8muU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E613606A33B
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 14:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mevu8muU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AE81F00936;
	Mon, 14 Dec 2026 14:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259737;
	bh=vVLsx9r4/UFqHsgwehPTYLiI4yywllg+fSjsK+FkxDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mevu8muUy0VEuEjDkjwXz3u5t+ywGz8GtChocouJ64bz5erqAb5Saxx2Xa0ftMjTL
	 lJM773PfcrBXWcrZRSBDoZ+J+iTdQpjEdRhFExJHi8Drf6Hnuc1kTYRqdzkPyTZN5H
	 qgFPG2erFm48nZLhHkiS9LizrmoHJcjZj/ojzcWMiT0OL1JGT+Zr34a7YcX9HIAviR
	 3InEQsAv5mXUTHkNznAeXKzzv90ANW+f6WZ8fJSEZD4dXGZHQzAk39Ibyjr+4Qovdi
	 ODwTl7Vfn+fi5YBE/7uKZJX+gT7Vt3gp0j5wCELnm+bPOi21yIY2SNLyEmVvsEouYS
	 rPOoExlWbRkeA==
Message-ID: <sashiko-outbox-268767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] fbdev: acquire firmware framebuffer apertures
 before mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Javier
 Martinez Canillas" <javierm@redhat.com>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>, "Helge Deller" <deller@gmx.de>, "Hans
 de Goede" <hansg@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
 <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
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
Date: Mon, 14 Dec 2026 14:48:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fbdev: simplefb: AB-BA deadlock on -EPROBE_DEFER after early
  aperture acquire
--

commit ff5bac122dfe845475322e1f30a173cf4e789057
Author: Mikhail Rudenko <xyzzy@yandex-team.ru>

fbdev: acquire firmware framebuffer apertures before mapping

This commit moves devm_aperture_acquire_for_platform_device() ahead of
framebuffer mapping in efifb_probe() and simplefb_probe() so each driver
claims its aperture before mapping the range.

> diff --git a/drivers/video/fbdev/simplefb.c b/drivers/video/fbdev/simplef=
b.c
> index 60e5dcec201ff..f682ead384bf6 100644
> --- a/drivers/video/fbdev/simplefb.c
> +++ b/drivers/video/fbdev/simplefb.c
> @@ -599,6 +599,12 @@ static int simplefb_probe(struct platform_device *pd=
ev)
>  	par->size =3D info->fix.smem_len;
> =20
>  	info->fbops =3D &simplefb_ops;
> +	ret =3D devm_aperture_acquire_for_platform_device(pdev, par->base, par-=
>size);
> +	if (ret) {
> +		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
> +		goto error_fb_release;
> +	}
> +
>  	info->screen_base =3D ioremap_wc(info->fix.smem_start,
>  				       info->fix.smem_len);
>  	if (!info->screen_base) {

[Severity: High]
Can acquiring the aperture here introduce an ABBA deadlock between
device_lock(&pdev->dev) and apertures_lock when probe defers?

simplefb_clocks_get(), simplefb_regulators_get(), and
simplefb_attach_genpds() run after this point and can return -EPROBE_DEFER
on Device Tree systems.  When probe defers, really_probe() runs
devm_aperture_acquire_release() while still holding device_lock(&pdev->dev).

If devm_aperture_acquire_release() reads ap->dev before a concurrent native
GPU driver enters aperture_detach_devices() and clears ap->dev, the two
paths lock in opposite orders:

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(&apertures_lock)
lock(&apertures_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: __device_attach() -> really_probe() -> device_unbind_cleanup()
      -> devm_aperture_acquire_release()
CPU1: aperture_detach_devices() -> aperture_detach_platform_device()
      -> platform_device_unregister() -> device_del()

Both simplefb and the native GPU driver hang during boot, and any later
driver acquiring apertures_lock blocks as well.

Moving clock, regulator, and genpd acquisition ahead of
devm_aperture_acquire_for_platform_device(), as simpledrm_device_create()
does, avoids publishing the aperture across -EPROBE_DEFER since none of
them use info->screen_base.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-efi-earlyc=
on-v4-0-b4b2bb62a6e4@yandex-team.ru?part=3D2

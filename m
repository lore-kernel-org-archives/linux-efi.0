Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313742;
	b=1l1oGytoqHVievAyF8NryxVDvi2Ore0nvm/ch8sPSLITmZpOAjqCjYQnqX+NCL+43lPa
	 15tjy1k8s8aopmB2CSCcbcw6blyyue0KQxYDf1M+yp2zVR0NIMbT6pXKATBDEsrloMgZE
	 e1OYoWm4FrCteo/GBRSWZYtzdpxet9idq/kNz/UQV8c6cgJbl53FxStJXvbntxmWTgt4M
	 6GtQaZP4e8aeMd+4iqLfZ5TtpcgM4XG5AJKzpIRg2W2UP0VqCCtG1sBPjtg1RU3HBwlF0
	 e/eaEcBgOKKhCvynA9q/U3k59rWaqPYcd2UsV3L66ckNgtDM68CpOZytfsaZnyWtPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UXg+m9L66Wnp1+UPcF8Fq/vUXokvV6oNQG94h8AQhPM=;
	b=egPfjKLV8n+Gn66DcWDkwLH7UYIn20nFOJPp60Gp9mgob/tF8GCuFs1fcJxMKJwD6vwb
	 ZP/tfp8HPibUomQDVZF3nZZOz/huJwXWqenJAN4DWiRdP5C+HTPW3w+Iu2DBStrI/Sjva
	 /c2t/8tQYBD/8q6za3gJ/F785kZDBVGqnE/njvVz/C+pDdPNn3V3xMBIOBEspjPuvTnjS
	 6AXGfMX+vQFsZXdBOIJe6Y7YsD4NwkTB6so4hE/vSdrLL8jpeUOSlUyvBb/7rkOc2ryp7
	 vfbWx9h4+tqKNGQ/wOdQhuS6EY+wFbRo0wWHSLtaO7ES2TYbh54HoiPQLyXOIbQy5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMw23kgC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CAC606A32D
	for <linux-efi@vger.kernel.org>; Thu,  3 Dec 2026 16:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMw23kgC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0161F000C1;
	Thu,  3 Dec 2026 16:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313742;
	bh=UXg+m9L66Wnp1+UPcF8Fq/vUXokvV6oNQG94h8AQhPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QMw23kgCcDIZVIxXYZh8dtxE20ktVArrgZ5bE6KC0sc5fp+7dyCsbdvYCwOoCiQ60
	 Tdjv3PENcAfwTjJW/sIaqcxW7Ox68iHjXqg0x6AlwzFpBw5tjikQqVe3+u++MGwRp0
	 8VtgM7gYveL5XKTi3P2UEZKi69je2pDa7wEBnzzMykEoGXJ5djtwW/xBeLey6C9gs9
	 ici5QStAz9ylgLtHFaTg0O2K1fvF7OwE73qchfUxeN/DE0SNru5OlmvIghgya4I2sH
	 +R2b2TljCZiwPw1vE5Qh8fwIEpK+ENPFVbpQmiZERYuATjPdsQInkeJ5qx0tLbf+PD
	 LvWLlyva1EOiA==
Message-ID: <sashiko-outbox-248168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/efi: Map firmware runtime regions before boot
 services regions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alvaro Parker" <alparkerdf@gmail.com>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, "Chun-Yi Lee" <jlee@suse.com>, linux-efi@vger.kernel.org
In-Reply-To: <20261203153018.26852-1-alparkerdf@gmail.com>
References: <20261203153018.26852-1-alparkerdf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 16:02:21 +0000
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] x86/efi: RESTORE_MAGIC not bumped after EFI VA layout change
--

commit 03f226dbe02bf71f5724925527936ff61337bf15
Author: Alvaro Parker <alparkerdf@gmail.com>

x86/efi: Map firmware runtime regions before boot services regions

This commit splits efi_map_regions() into two passes so firmware runtime
regions are mapped before boot services regions, preventing boot services
layout changes from shifting runtime virtual addresses across boots.

> diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
> index f569d9a7c5ab6..31af1b0876d41 100644
> --- a/arch/x86/platform/efi/efi.c
> +++ b/arch/x86/platform/efi/efi.c

[ ... ]

> @@ -713,31 +728,56 @@ static void * __init efi_map_regions(int *count, in=
t *pg_shift)

[ ... ]

> +	for (pass =3D 0; pass < 2; pass++) {
> +		p =3D NULL;
> +		while ((p =3D efi_map_next_entry(p))) {
> +			md =3D p;
> =20
> -		if (!should_map_region(md))
> -			continue;
> +			if (!should_map_region(md))
> +				continue;
> =20
> -		efi_map_region(md);
> +			if (efi_is_firmware_runtime_region(md) !=3D (pass =3D=3D 0))
> +				continue;
> =20
> -		if (left < desc_size) {
> -			new_memmap =3D realloc_pages(new_memmap, *pg_shift);
> -			if (!new_memmap)
> -				return NULL;
> +			efi_map_region(md);

[Severity: High]
Should RESTORE_MAGIC in arch/x86/power/hibernate.c be bumped for
CONFIG_X86_64 here?

On x86, CONFIG_ARCH_HIBERNATION_HEADER is always enabled with
CONFIG_HIBERNATION, so check_image_kernel() skips utsname matching and
only runs arch_hibernation_header_restore(), which checks RESTORE_MAGIC
and the e820_table_firmware checksum.

Because this two-pass mapping changes top-down EFI runtime virtual
addresses, an image resumed across a kernel upgrade or downgrade spanning
this commit is still accepted.  The boot kernel relocates firmware with
its own layout, while the resumed kernel keeps its old efi_mm.pgd.

On the first EFI runtime call after resume, direct calls such as
virt_efi_reset_system() bypass efi_crash_gracefully_on_page_fault() and
oops, while relocated addresses that overlap another mapped region can
execute or corrupt wrong memory at ring 0.

Bumping RESTORE_MAGIC for CONFIG_X86_64, as done in 29671cabfc09
("x86/hibernate: Ignore page-zero RAM in E820 checksum"), ensures
incompatible cross-version images are refused cleanly at restore time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203153018.2685=
2-1-alparkerdf@gmail.com?part=3D1

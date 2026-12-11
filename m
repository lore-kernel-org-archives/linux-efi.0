Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985493;
	b=t+q+3vE15hfbscO8KiRCFCb13vyPSfcaCKTr0HD0xRbpcnMBq+aXTluuDUF/0CjyiZ8a
	 4pgHzcekUkwzorprIIBMsLZi5cSkK7nmB8kcwl/zrGCclxy/a0CXv+S3IndReB7vZM9Ad
	 17MJyW8mooFxEozE8xnsqSWFlr7ea70t+Z86f6BlJW9qOCIcnInh6YIEIFY1o9t+OUPo7
	 H0VJyoAuLBcigfJ7c+ARI1LEUJI71VTDgCZu5XQgwRHMfzrKNsYV9bwTbhVYmKGpt8kYN
	 K1s0SZQZK62yJ6P2nZJcNcsXPAU4Oyj1fuZMpmlzw5tQEYiEfX02ACBj6GSOYje97Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kcVnm18QmuAExptWR9Pm1tY7z8hEztXN8G8T3nUrsbw=;
	b=z++MOcfc8laDXOpIDk5t30TRsBpOKOEdEb8C1VnJ9l5jO57lHwj7gRLHP2Dz8SSHaj6J
	 SFaJKaq2YWJ89tNlkqoyrhHa+zGmTI7UwIh/NH3poPeVmucEU7btp4RB82t5ZMTGr5EK6
	 YNyH8QAyhv2fdDj+bEW0X9FahdwdakxG7nHXKuxWcmNIyiwz0U1Tk1XegY4RVbVZWvJKR
	 cTG/pislEnkPEHJll0dfelz4faXh7SPumIvWjR5HfmL7Vm5IxF35giZt7v5aDpw7NplgW
	 qzHfwezaNDrBKqhNdfw+bYBnAomDxhx0umFsSP4S2iluT4nTRXy2wHOAwAu21E+bkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgxQ1gvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9F6606A31D
	for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 10:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgxQ1gvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2331F0092B;
	Fri, 11 Dec 2026 10:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985493;
	bh=kcVnm18QmuAExptWR9Pm1tY7z8hEztXN8G8T3nUrsbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgxQ1gvkp9uKgQKY+RNwXT2dW54/zCB/+jX+NRTbL8HZKwgD+k5XtpqM5DSDbayEc
	 QFelXQb9HM0POA8HycR27LZdqxJIei6KBUz96lGeLPvyCGuONbzI/h9jfkYZBuJAID
	 2xA4WosvnWVQiyJMvqhQ3uXt8+rjhpcsdVds/1G2WZJ9r9140NXAe5uFon7REiBrg+
	 37P4BQ62GaJzv5hX2bpZRVUXXs4/A5fxhx6Us1ARHcr/sPmcLbJyKa0sH/+xCtHRw3
	 N/cYJsTwBfZG9G2bg2QFfZkqrLz5lLuAbAomQm+FTuRfkuXjYPQJDGsssc/W7voWnN
	 ahOzyByNvNB/g==
Message-ID: <sashiko-outbox-263116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] efi: fdtparams: reject a DT parameter with an
 unexpected length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>, ardb@kernel.org
Cc: guozh23@xiaopeng.com, linux-efi@vger.kernel.org, "Liu Chao" <liuc63@xiaopeng.com>
In-Reply-To: <20261211101646.1859696-1-zhugl3@xiaopeng.com>
References: <20261211101646.1859696-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:38:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] efi: efi_get_fdt_prop() overloads return 1 causing contradictory
  DT logs
- [Low] efi: missing Fixes trailer for commit e457ed516a67 in fdtparams
  bug fix
--

commit 88545a31b4e034a15916a5d5c12220a5c1131891
Author: Liu Chao <liuc63@xiaopeng.com>

> efi: fdtparams: reject a DT parameter with an unexpected length
>
> efi_get_fdt_prop() reads a DT property as a 32 or a 64 bit value:
>
>     prop =3D fdt_getprop(fdt, node, pname, &len);
>     if (!prop)
>             return 1;
>
>     val =3D (len =3D=3D 4) ? (u64)be32_to_cpup(prop) : get_unaligned_be64=
(prop);
>
> Only properties of exactly four bytes take the 32 bit path, everything
> else is read as eight bytes, so a property that is shorter than that, be
> it written by hand in a board file or the result of a truncated blob, is
> read past its end.
>
> Refuse a property whose length is neither of the two.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This fixes an out-of-bounds read introduced when efi_get_fdt_prop() was
added.  Should this include:

  Fixes: e457ed516a67 ("efi/arm: Rewrite FDT param discovery routines")

> diff --git a/drivers/firmware/efi/fdtparams.c b/drivers/firmware/efi/fdtp=
arams.c
> index b815d2a754eef..007ff57139b32 100644
> --- a/drivers/firmware/efi/fdtparams.c
> +++ b/drivers/firmware/efi/fdtparams.c
> @@ -68,6 +68,12 @@ static int __init efi_get_fdt_prop(const void *fdt, in=
t node, const char *pname,
>  	if (!prop)
>  		return 1;
> =20
> +	if (len !=3D 4 && len !=3D 8) {
> +		pr_err("DT property '%s' has an unexpected length %d\n",
> +		       pname, len);
> +		return 1;
> +	}

[Severity: Low]
Does returning 1 here cause efi_get_fdt_params() to log contradictory
messages?

efi_get_fdt_params() treats any non-zero return from efi_get_fdt_prop() as
a missing property, so when a property exists with an unexpected length it
follows the length error with "Can't find property ... in DT!" (or "UEFI
not found." for the system table property).

Returning distinct error codes (such as -ENOENT when !prop and -EINVAL for
an invalid length) and handling them in efi_get_fdt_params() would avoid
the contradictory diagnostic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101646.1859=
696-1-zhugl3@xiaopeng.com?part=3D1

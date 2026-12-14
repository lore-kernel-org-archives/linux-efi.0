Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237233;
	b=0HKG5BhRQC5ecp+pQ9ruxZtVaR6PTsXcyI2MxPyYkrSO24PG0r6ZZ7WtJEButNvujG1I
	 jW8O6pcAP/JZXGXVOYc74/Tzpq3m+LNDff8XTDd6wILkFSj92RxmKff/BLLXsjErnEjRd
	 LGdMDl7FvnnrBeYmFOUOdCUf5cdz92LViYR5fdvbkjQqzF0+o5LBPitpIncLl/B3iwH4K
	 UU0uOyNOgy4nxubfFzDmB15DjqBwILL6XTM2qc0U0uiOiITvBFodJTkx1L0/oiWzd+RdQ
	 8BK4EyOxpB169W4Nx5NLu/aOmXmTHx0wXrmAi39Hou1ilMJedJbb02E+pxTBB/NABTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aJ9OoDZAZAIGzA68omV3p1t6DxMyfKAJ5vsBTg4+cBo=;
	b=QwRmgf1W0+T/+bCTLxbGFfZEVnzKQCRNmEJ4QKJhqcYFKk2c79sVrWspMYnP0FFBFImX
	 XLvm5O2n1/J1uTFMPwmkp2OMzt7QMg0CPlAFPqxla/QTUw6nvFpMaMW2Dt8MXp5zmjH9f
	 /vQqYCL4aUnSjkctY6onprNB67/qAmHFnmjLgENtLlLUmVZJHAdYsMXXXIf5t3s2tBZTa
	 ROVAJCLLzhmzRouOjXonpjp6Aelb173NSjRHqwREiv+0z1+WSKdLKcOmYhnVEDWUAltfW
	 Dx7icbM9nx52AB2Duq7RU8wu5xf5xMAUwEYepXjCxbUDzWLk3aAU/JYxDaaGLfoODRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7mKzvTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DA5606A31D
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7mKzvTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84DA21F01564;
	Mon, 14 Dec 2026 08:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237232;
	bh=aJ9OoDZAZAIGzA68omV3p1t6DxMyfKAJ5vsBTg4+cBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a7mKzvTavJuAPOir0mp+2r8Hy751adOkOA7aRBlC1i15DvYu16d18JekhywXuh/KO
	 v4GuXXQbuDO1zj0RQVBkPLl9RcNsyDylZrTt0LPZmdIMOgFWTm0Tqr2w+QO+hJsrLc
	 tubYdGHHlPhHMb3DH+pLEFAVjNAE+0QC3SZxss5Zd6WHOm50xH/1XZkFAsRUOXLrwP
	 0o2dUk36zbd8zkdaVWbcHjn2/YZnElh7df7h3qoVh5NVoHa5L3s6lXNE2BYZn8ZpwU
	 QDmrqDxfJrs+vT6eanfcWkSOS0tGvsItrRW/l9NkLdyZ21jKJJLlTiK6XsHe/9FFfe
	 EjvUCJtIe5BIA==
Message-ID: <sashiko-outbox-268123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] efi/cper: check the context information record
 before its size is used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>, "Ard Biesheuvel" <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org
In-Reply-To: <20261214082234.52772-1-zhugl3@xiaopeng.com>
References: <20261211101645.1859675-1-zhugl3@xiaopeng.com>
 <20261214082234.52772-1-zhugl3@xiaopeng.com>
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
Date: Mon, 14 Dec 2026 08:33:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] efi/cper: duplicated length-check error block in
  cper_print_proc_arm()
--

commit a75dde072552a5162753e018738fe3a3f41ccbef
Author: Liu Weibin <liuwb@xiaopeng.com>

efi/cper: check the context information record before its size is used

This commit adds a bounds check in cper_print_proc_arm() to ensure the
context info header and its register block fit within the remaining
section length before reading ctx_info->size and computing the aligned
record size.

> diff --git a/drivers/firmware/efi/cper-arm.c b/drivers/firmware/efi/cper-=
arm.c
> index b21cb1232d820..6404646e806d2 100644
> --- a/drivers/firmware/efi/cper-arm.c
> +++ b/drivers/firmware/efi/cper-arm.c
> @@ -313,9 +313,18 @@ void cper_print_proc_arm(const char *pfx,
>  	ctx_info =3D (struct cper_arm_ctx_info *)err_info;
>  	max_ctx_type =3D ARRAY_SIZE(arm_reg_ctx_strs) - 1;
>  	for (i =3D 0; i < proc->context_info_num; i++) {
> -		int size =3D ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
> +		int size;
> =20
>  		printk("%sContext info structure %d:\n", pfx, i);
> +		if (len < sizeof(*ctx_info) ||
> +		    ctx_info->size > len - sizeof(*ctx_info)) {
> +			printk("%ssection length is too small\n", newpfx);
> +			printk("%sfirmware-generated error record is incorrect\n",
> +			       pfx);
> +			return;
> +		}
> +
> +		size =3D ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
>  		if (len < size) {
>  			printk("%ssection length is too small\n", newpfx);
>  			printk("%sfirmware-generated error record is incorrect\n", pfx);

[Severity: Low]
Can these two adjacent length checks be collapsed into a single check to
avoid duplicating the error-reporting block?

Since each context info record is padded to a 16-byte multiple, checking
len < ALIGN(sizeof(*ctx_info), 16) ||
ctx_info->size > ALIGN_DOWN(len, 16) - sizeof(*ctx_info) handles both the
unaligned and aligned bounds in one place and drops the duplicate block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082234.5277=
2-1-zhugl3@xiaopeng.com?part=3D1

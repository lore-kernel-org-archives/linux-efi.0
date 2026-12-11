Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985743;
	b=tAP44u7VeU1D+jkdXzPiLiekUo81Z4iAZbjByTxCIqo7UvD+6lAxEGddWoceuaS6DQbg
	 6uZ//JJPWOSXwuw8w39JC+ZY7uV+dlOOOSmEYKckE3HeQXaBSKA9Em6oHncVy7HE2iMVf
	 BsK27yjyUO8VRWVwBqTuF9xCTfinyeUjFrGOKCj+nFsRf/9PFTKUvaqf1BtWRIwqOTldX
	 UlyjfsrmXjYM8lcaSYFv5gnzEyZ0LTkq7PDKqDTAApSyC40AsP35z98bF7P9+mQckEvTc
	 z4s0Xd+gzOkzVLNruDvirzT378te/D7MUb9RJ9tyh/Q6ZEwgXw8imCev0OyHo6K2/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7iTULzHc1zWxOOGczu7XSF+kN0RqYpkSH+olvM/jws=;
	b=XEt+xIp6346Dma5+IjckOUK+5Zzs+RhmBkyAngqe+ivbsHaItzCMl5cXbL+54cW8AiMd
	 FyTN5kzzFmaXWRb2VBwKKUZN/NrPf+maut7jQpS0Og9w+CKUQotcJpXnjKe1XrbBxppl/
	 Vz6IvZsqtcljyY5lWU8Iubk4K/wuScGGsi/QeEvAvExnZQFLOUUPNKfWlh306El2/KdQW
	 qi4U/llvEE/RCApHmFGEtVXjEndcfKARxNeDg2pR8PNptxayttD+CYrdF77c89gVoCahN
	 eYrSK5TXYosvmTbfqQFktRs5Y0jn5aViCQ4nuoOp1rLiosL/e/iXNh/c6p2Y0ejLAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3+iRNUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A33E606A325
	for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 10:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3+iRNUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36AC11F0093B;
	Fri, 11 Dec 2026 10:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985743;
	bh=y7iTULzHc1zWxOOGczu7XSF+kN0RqYpkSH+olvM/jws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3+iRNUNwBOPQ5Z8pPbWonEoOmvxB3XCFd2ZiZOIbT3rbzQdHhv5r3dKnHLwwUgwL
	 FGVWZkeo+piGcNWjANEG/355BqAaqCAB8aKkL7bYkpvJuKQb+k+dqSAqigzzRFzCmv
	 R/izd4rAgFWwYH5vzxrpVyRg611rEWt74SAjlczawfsLdnWrDg7qAetJvK00UkQIxd
	 nkaO2GzHAxJATSFBJku+rqslLokQZ0RN763J2WMbwLhsY4QwZUHNdO3V13lDWpI0R5
	 2KI7VMgHphFEo2mSl9TDW76Iqdv0BGhsv4hJv0Am7Yf+CTa1dAY5S6jLOgntaH88O/
	 DpAFSRgiu1cMQ==
Message-ID: <sashiko-outbox-263129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] efi/cper: check the context information record before
 its size is used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>, ardb@kernel.org
Cc: guozh23@xiaopeng.com, linux-efi@vger.kernel.org, "Liu Chao" <liuc63@xiaopeng.com>
In-Reply-To: <20261211101645.1859675-1-zhugl3@xiaopeng.com>
References: <20261211101645.1859675-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:42:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] efi/cper: pr_err() in cper_print_proc_arm() overrides caller log
  level
- [Low] efi/cper: missing Fixes trailer for commit 2f74f09bce4f
--

commit edce8cbaebd57a76f52d00d42dd5538a2a4cc4e7
Author: Liu Chao <liuc63@xiaopeng.com>

> efi/cper: check the context information record before its size is used
>
> cper_print_proc_arm() walks the context information records of a
> processor error section and takes the size of each one from the record
> itself:
>
>     for (i =3D 0; i < proc->context_info_num; i++) {
>             int size =3D ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
>
>             printk("%sContext info structure %d:\n", pfx, i);
>             if (len < size) {
>
> The length that is left in the section is only compared afterwards, so a
> record whose count says there is one more entry than the section holds
> makes the driver read the size field past the end of the section, and the
> size is then used to advance the pointer through the record.
>
> Check that the header of the record is inside the section, and that the
> register block it describes fits as well, before either is used.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This fixes an out-of-bounds read of ctx_info->size in cper_print_proc_arm().
Should this include:

  Fixes: 2f74f09bce4f ("efi: parse ARM processor error")

> diff --git a/drivers/firmware/efi/cper-arm.c b/drivers/firmware/efi/cper-=
arm.c
> index b21cb1232d820..42bfa4f23dd66 100644
> --- a/drivers/firmware/efi/cper-arm.c
> +++ b/drivers/firmware/efi/cper-arm.c
> @@ -313,8 +313,17 @@ void cper_print_proc_arm(const char *pfx,
>  	ctx_info =3D (struct cper_arm_ctx_info *)err_info;
>  	max_ctx_type =3D ARRAY_SIZE(arm_reg_ctx_strs) - 1;
>  	for (i =3D 0; i < proc->context_info_num; i++) {
> -		int size =3D ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
> +		int size;
> =20
> +		if (len < sizeof(*ctx_info) ||
> +		    ctx_info->size > len - sizeof(*ctx_info)) {
> +			pr_err("%ssection length is too small\n", newpfx);
> +			pr_err("%sfirmware-generated error record is incorrect\n",
> +			       pfx);
> +			return;
> +		}
> +
> +		size =3D ALIGN(sizeof(*ctx_info) + ctx_info->size, 16);
>  		printk("%sContext info structure %d:\n", pfx, i);
>  		if (len < size) {
>  			printk("%ssection length is too small\n", newpfx);

[Severity: Low]
Does pr_err() override the log level already embedded in pfx and newpfx?

Callers such as __ghes_panic() embed a KERN_* level (KERN_EMERG) at the sta=
rt
of pfx, and printk_parse_prefix() keeps only the first prefix.  Using pr_er=
r()
prepends KERN_ERR and downgrades panic diagnostics instead of preserving the
caller's level with printk() like the rest of cper_print_proc_arm().

Returning before the Context info structure header is printed also emits the
indented newpfx line without its parent structure index.  Printing the head=
er
first and using printk() here would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101645.1859=
675-1-zhugl3@xiaopeng.com?part=3D1

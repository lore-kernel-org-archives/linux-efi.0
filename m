Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985830;
	b=h64Juu9G/AwfaCIXGgN2cQ+sk1CKRUOiEzKy5zzS2QZzCh0cxP7vww2AY6GehsxFur3m
	 aJLf4z189+MQ9PWjF6LYtijuTiFz/1LS73chNwYHLTjEZYjLPXYHBlOI0z+8vZz3eG7r/
	 xdvA0PKYBTDNr4GgdnqAL/073JuofoA9hqCKrd1uIXkkv96zr138lytAuCmDkbNSLVdWe
	 HZHPEoC6Sy6S8Mq/gPG0xQKT4/ChZnFrv3oiyNeWuZnDii3lZcMZMbQwRciHXMOVRw5qa
	 tTCBNvb6NLlpRK0h4wSabNIcZzYspPXcxtPRRx7p5mMFpMiumjx+8YRj2WB1iwSoC9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K/hONzvfVh/KQD9PHDFFyBf4ZDqx2esoAeBPe1sNI/U=;
	b=0P07TRIpeLtOnABZbN+ofDpRh7nzlUbKr+wEyGbgrAuXsLmUh3Stw2dKaDMW+PCBULeC
	 Sc8u4xTCfYZt98CGz8SqBitR1NKaVMycqzl8z2nL8ufUSHje26t/n2eLSUJ2CKU4vGoMC
	 s+IOkSL1CwOWUbWE7XuYzGdj7RHtCBdjYGUrogB3qDvxbfotbQNTEsYJbKIbxfGtnVl1u
	 YMOO9He9j0X2g8KoegfUXICrHUglFGjxe00cPe6dKmrlc4TZnD9e6/9njlX9UaiYXdZj+
	 apsJ1GVz+ZeAA0K6wmKGjIPwV/wmDGoIzgg0/uHy8/o7oKDvaODIauuMm9SiOdz6R9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI9vmD2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D35606A31A
	for <linux-efi@vger.kernel.org>; Fri, 11 Dec 2026 10:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI9vmD2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED231F0093B;
	Fri, 11 Dec 2026 10:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985830;
	bh=K/hONzvfVh/KQD9PHDFFyBf4ZDqx2esoAeBPe1sNI/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YI9vmD2CEYhIEzQKaMNdEhbqINSTPqvX9qdHHVU57HbbbYmExbBDIIxbPSOzmJjLy
	 C0492cabPPQgz+czV9v27Wue/ghDPkXo9rAbqlm7pwe77ZG6VKg+03+DpIMb9X4u/I
	 6nmYwhX0/+7FGDUFKzoIDFqHvS9HDZouY/Wfj4PQFpBxXSYW4wzQ+wfA3HKGpPhcu5
	 9igwBBCZaFccaobN6LKscGbrowAtqG8fLK3Ry5RHTous4sJMgHYUL1R1s5fAlPyV41
	 p+xBuAJn6DvDAOix5mvM+rG/MGTwreqks2oTIdHrH62QaOVC/nrjRDUlFkae9sOIxB
	 CNXRviL9lBNjw==
Message-ID: <sashiko-outbox-263132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] efi/cper: bound the CXL protocol error dump by the
 section length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>, ardb@kernel.org
Cc: guozh23@xiaopeng.com, linux-efi@vger.kernel.org, "Liu Chao" <liuc63@xiaopeng.com>
In-Reply-To: <20261211101644.1859654-1-zhugl3@xiaopeng.com>
References: <20261211101644.1859654-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:43:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] efi/cper: missing Fixes trailers for cxl_cper_print_prot_err()
  bounds fix
--

commit efc01d893bacf2c4e956c577e655145c134a8a03
Author: Liu Chao <liuc63@xiaopeng.com>

> efi/cper: bound the CXL protocol error dump by the section length
>
> cxl_cper_print_prot_err() dumps the DVSEC and the error log of a CXL
> protocol error section, taking both sizes from the section itself:
>
>     print_hex_dump(pfx, "", DUMP_PREFIX_OFFSET, 16, 4, (prot_err + 1),
>                    prot_err->dvsec_len, 0);
>     ...
>     size_t size =3D sizeof(*prot_err) + prot_err->dvsec_len;
>     cxl_ras =3D (struct cxl_ras_capability_regs *)((long)prot_err + size);
>
> The caller only checks that the section holds the fixed part of the
> record, and the function is not told how long the section is, so a record
> that declares a DVSEC longer than the section makes the log dump read past
> the end of the section, and the error log is then read through a pointer
> that is outside of it as well.
>
> Pass the length of the section to the printer, as the ARM printer already
> gets, and refuse to dump either part when it does not fit.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This fixes out-of-bounds reads in cxl_cper_print_prot_err() introduced by
the DVSEC dump and CXL Error Log decoding commits.  Should this include:

  Fixes: abdbf1a25daf ("efi/cper, cxl: Decode CXL Protocol Error Section")
  Fixes: 2fb6999dd06f ("efi/cper, cxl: Decode CXL Error Log")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101644.1859=
654-1-zhugl3@xiaopeng.com?part=3D1

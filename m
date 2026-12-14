Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236555;
	b=USf2cODCLDmZlyVP53fKQcHcVpAISOthqTOSWjtxhOnPIBOJKqHlx2qiXfaMg2I3Yp9p
	 uoxpzInsR9P0P4SYhzctssWayZZWkjLNjqnK5TopB5PrMn3BAP1Rz2lSzSgzClqaP3zqd
	 DsdRg8F4GMLiVUx/aXbwNehgr8vEsBu2Vbv9RV1mqX8AYWxlAy8GjKQdDdUGt6BPqtUNo
	 BFMAo8sBDsGrJpqtJga+KTbfQAefHHpJJeOTLzcj6tEkONY+/9qdq5uifaT1kBhpN85o5
	 Ccz+e8KFVZJFjAvjK5t1535clIkQTYEKIgCSNjH4G9qQOISP06J6pLTyXR/I02S5+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236555;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0he0gxLaZEa/1rkULOWNY1L8F+08kUIhZYt841BzRQ4=;
	b=f8lmggZTagyxhst47BXPQGW/oLY7LlioQ+Q52H7N2C8ArTfDZdIzGQKpLkfsXfbc48dN
	 TwD3+4lyLPJAwdKFu8dagbWVbLDA6u4MNQh8L0cKvm2Wo9Yp+We520jH8cBonyhHTdXG3
	 pM9AIVAqMstM5svYH78aRt0PhyK3BjYViQu9fSJEFwSHNmWkbyno0dlIZy/sks6TJpMqK
	 iYPm4ZRh+umUQpRCdUeEQZQ95NnmQ/R7LKSntCEYgDzcTMvXjw1KaKD3DQ+l4BL6MnXxX
	 JebEPJuIAD00/taEEqaD13bhzG1HXJ2DOS7U/8viBpAvZnUiIW34nze7OVA1HqC2fhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=uHt7E11v;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B1A606A329;
	Mon, 14 Dec 2026 08:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B1A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=uHt7E11v
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236546; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0he0gxLaZEa/1rkULOWNY1L8F+08kUIhZYt841BzRQ4=;
	b=uHt7E11vtVtpjtG7gKskOgmHAHNg3Nqs24xUqg7M6VQQzCFsAFNsS1OGsk5hX2eigYvTbeVvl6lkhg6uhW6HbX3W2KrFOBsfjgwQFAwXaqPTFzKPVTsivwMOmJ/L2IL+ER4t3C1Wa1Lz9jTFSs9NKGQfHQk8iN3IzfBdzU3PF+0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2098209|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0493162-0.000225712-0.950458;FP=16640550086899997935|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kNOAFal_1797236545;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNOAFal_1797236545 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:25 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] efi: memmap: refuse a memory map without a descriptor size
Date: Mon, 14 Dec 2026 16:22:24 +0800
Message-ID: <20261214082224.52484-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211090611.1807226-1-zhugl3@xiaopeng.com>
References: <20261211090611.1807226-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026, at 10:06, Guanglei Zhu wrote:
> You forgot to explain why this is needed. Surely, if the memory map
> is corrupted, EFI boot is going to be broken anyway?

You are right that the commit message does not say what goes wrong, and
the answer is not a crash.  It is what happens on an architecture that
does not trap on a division by zero.

  - On x86 the division raises #DE and the kernel dies inside
    __efi_memmap_init(), before anything can be printed.

  - On arm64, UDIV by zero yields 0.  This is an architecture rule; I did
    not measure it on hardware.  nr_map becomes 0 and desc_size stays 0,
    but the map is accepted and efi_memmap_init_early() returns success,
    so the existing panic("Unable to map EFI memory map") in efi_init()
    is never reached.  The first walk over the map, which is
    for_each_efi_memory_desc() in reserve_regions(), steps its cursor by
    efi.memmap.desc_size, and with a step of 0 it never leaves the first
    descriptor.

I replayed the two statements and the loop of
for_each_efi_memory_desc_in_map() in a userspace program: on this x86-64
host the division kills the process with SIGFPE, and with the result of
0 for the division the loop made a million iterations without moving.

With the check both cases take the path that already exists: the arm64
kernel panics with "Unable to map EFI memory map", and on x86
efi_memmap_init() returns an error and efi_init() returns early, so the
kernel boots with EFI disabled.

I have no firmware that writes a zero descriptor size.  On x86 the value
comes from the setup data of the boot loader and on arm64 from a DT
property written by the stub, so this is a hardening of an early boot
path and not a fix for a reported failure.  If you think it is not worth
carrying, I will drop the patch.

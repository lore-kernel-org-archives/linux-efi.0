Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236553;
	b=o+v98RD1J8l472aErzNiR12xy1aJuSvT3gVa49lx6LlI8RdHT3YnWyNQdklphBe7enCI
	 DR8r3M+BHjOqwwfyiDZ0obKizGXysJkAQKKSWjzLb1WYxbQZ3l0RqTy0/8fb61D+h+Kvv
	 DSvl3yhJAhe9P/ZcUyngCxRgKlQgz1iLI3zfV8fLSWVCF01KXf9f1LJf0EEZb1ytvAKD4
	 4uzC3bYSa88heyOXTFnVRa9IuEiRYdImmRyS9t79Gzb5YCiNeMTk8ov/22XhQf1mXzMH9
	 hX/k2pc2OKW8+fKoIu1aY8AE+IePKiFjsYPn/55/lGmaLX7zbJderObCPqsfKK5HJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236553;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1gzuvYCDtyl4KeXQvoy2bPRt8qVtvm7SCezJZ6Tw4g=;
	b=KHgVqtOfRAWrt2M0nQUF6krubGM6kVVW8FjklskhEZb3ZVsfe4NeSLFDUQsQ3ICG4uC/
	 VaAa+52mchFzeAbSGP+RgNuORfNwGk/QR5PNNf5IAPrK+sS905c2IrZKnT4YE82cdUSZI
	 cJ22HpfzpFuId1nOTaGKG+QLIayjAuDp6wTGoxbMwRyiix4wFrg+DTn8MozhE1nSmYSOp
	 n6dQN/oriwrrMxKhJ9g1fEnsxiWDOIL3cv+znAaZbdRO4ZNxLhIMCju7H+g0L7PZE/JGc
	 C8dL786NsrakYBpVxs5TzGhSq9hYhMqY/C36X/B5iU3PqNypapiJ5mL/fOcfu8ClWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=auLDT8Y1;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B62E606A327;
	Mon, 14 Dec 2026 08:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B62E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=auLDT8Y1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236547; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=w1gzuvYCDtyl4KeXQvoy2bPRt8qVtvm7SCezJZ6Tw4g=;
	b=auLDT8Y1dRctGliBP2utoJAXYruFYP6pLgLnj9PT8twkMu1TwCCJvORa+CjuiVEjhTzT0/O0yk9/pDmMRrem2p9+7hfdds2AkJ5szKVhWU6Whu/ZxQRiVdf9hdwWUKSj0aLkZoN1/m+iVZUTVA0cKZ4N4ZZONGkHzacj++FrQls=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2038448|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0815775-0.00822095-0.910202;FP=13474546309068543323|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kNPZAm-_1797236545;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNPZAm-_1797236545 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:26 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] efi: memattr: compare the region sizes without adding the addresses
Date: Mon, 14 Dec 2026 16:22:25 +0800
Message-ID: <20261214082225.52499-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211090610.1807210-1-zhugl3@xiaopeng.com>
References: <20261211090610.1807210-1-zhugl3@xiaopeng.com>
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
> Can you give a concrete example of how this wraparound might occur?

Two examples, both with a region or an entry that ends at the top of the
64 bit physical address space.  I ran them through the old and the new
comparison in a userspace program.

1. A region ends at 2^64 and the entry lies inside it:

       region: start 0xffffffff00000000, size 0x100000000
       entry:  start 0xfffffffe00000000, size 0x100000000

   The end of the region, 0xffffffff00000000 + 0x100000000, wraps to 0.
   The old comparison asks whether 0 is below the end of the entry,
   0xffffffff00000000, which it is, so the entry is rejected with
   "Entry covers multiple EFI memory map regions" although it is entirely
   inside the region.  The permissions of the Memory Attributes Table are
   then not applied to it.

2. An entry ends at 2^64 and extends past its region:

       region: start 0xffffffff00000000, size 0x40000000
       entry:  start 0xffffffff00000000, size 0x100000000

   The end of the entry wraps to 0.  The old comparison asks whether
   0xffffffff40000000 is below 0, which it is not, so the entry is
   accepted although it reaches 3 GiB past the end of its region.

The patched comparison gives the opposite answer in both cases and the
same answer as before for addresses that do not wrap.

I have not seen firmware that produces either layout: both need a
runtime services region at the top of the physical address space.  The
patch is a robustness fix, and I am fine with dropping it if you think
it is not worth the change.

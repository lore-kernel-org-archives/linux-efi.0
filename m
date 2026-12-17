Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533365;
	b=UejSOC1vKrRL3KY/lOPoqfn/owtMeXJ8gt+jieksvvb/R4l8j9Ca6NTQ1s299g2FmkhM
	 uFIAgZ58cpBsnZpHM4qZqudOLpa6E0vGdPol87/8M1Q2thp5sYlUBmrKKFf4X4nCnkhK7
	 nFhGGQrOeh5yh6aqSExwoFuPc+8A+gLeqLDcpZpCOQmqZGrWc1YraE05Mqhng9juO0J6a
	 Z86OE5rNWYzlBJiKmPpra2CG88bt4mofKnCApN3//2nGxVjLnjHGGcwjdxILgqqg/UrB0
	 X/6dKAyUfF1K8u4ybC7ts6FxtuCp8InUmAzJwdgYf4IwFQF1SNNPsOiurbiudiwy38w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TAD2oc2onS7DSTLJSifcBlY8UEib6DfuYHBQddU5nbk=;
	b=y7GBGCoZk3SyQIUC+Zi1O44d3nuZznzmL9Z0lMb2C61HKVfLY2b8qwuRQJY4uXkQdfz9
	 LvgTG1K6/yiUM/SS+pUgBSRCOB2D9K2O0+/m7GbrrUtcUppUJngLViBjHIX6FFEFxZmqk
	 I3HzHRgm1mFZnF4/iBBK+dVVQ1qbKKiA00zfomzmOY0TPWdkwRMN0jcmEUKgLK6qCglAP
	 xkWdIxIEPtgZ9sewXv8VQ+nWlxpItiGLov+RxDvC51w97tdA/f1vc3umyuMsbBdmonHcI
	 4bDzfpTgSx+fH1Ru1XJxXocmht1HuzAYob1TvRRboA/OKcxodXFqwvG0tnc4ik8/ZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGHR7tvh;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BA1606C966
	for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 18:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BA1606C966
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGHR7tvh
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1013277a91.1
        for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 10:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533365; x=1798138165; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAD2oc2onS7DSTLJSifcBlY8UEib6DfuYHBQddU5nbk=;
        b=gGHR7tvha2jvgmji7ctEM9nN+zmL11hxbwRgxfr9WxFAEeQbi2wQ65SQF+N8Jw4XLn
         /yJvZzAL2gHqqbM35QRi0vTLyHpS85luShGNFF/1YBrCQyfUFJHqkPHwpe/O7x6KiRr/
         27JTjhLGsyDqW80TffueVMHQtPm2E9/hrZplZSrKVDco3HiwRfGRMsMnqD9LPHfzoPy3
         gy7UEPd+hNXPN3g6MAkUPByAvQWLR1dMKJAuHjm6y+X34T4+TgkPW7098iezw/wlfInm
         zdNG67NXrTaZP9UayMz3+fRuHeZJBH5WWiftGjyp1FdI1TwrBAZfEiItzSjMPR2PAwRg
         qIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533365; x=1798138165;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAD2oc2onS7DSTLJSifcBlY8UEib6DfuYHBQddU5nbk=;
        b=xmUSPlMEHsWVloQtJ+IKeiQzXQ6YdOxFhGcj35hXITdV67x2B0bI5irp+xH2vbVE0M
         BQcZWtp8XasCsTd/GxJXwVJztRf+hCBZVih1dEHF3+HuwJq3sNfZTKAlGm2NIZ+OQOu/
         lchU0U2EvVyIxbYnG2H2Z0o1gcLQPOu/zJ644EBjBqI3sQzcN5f4I2+aNOuD8b5TAOQw
         r8V7iu4fZMxAACvjs+5G74yqZhjRE4areiPZCN7S6KUWAbMk+gGX1wXBkyBLz+IrkGr0
         M4PXcItmi4jTQso/1xhUAjKc5z57jzM87pLlX1P3fJLjRCv/GcJDwvvmrfsBaynUOV4i
         a9Hg==
X-Forwarded-Encrypted: i=1; AL+hErGfPKo6hsohYzLsUEEwUquiSxpL8BuHhp6zgVU174Y6ihOClrKhHrOLskNLYtVe3zhZf/WL1fI0ReA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw+M5f7gndc8c0GxevY+83l3/GZQ0ihGVQpVjLwx9ER9VXZxLF
	p6nAjxweoO3KzkjcyNe9p8BLMAVPCSUR/0O2nWs6qkTx9IyXzoolIk9JrzD+JY+HfXuhg8+VRBW
	PGQpK7xbxWUAV5Jo9t0RWyPkiOhg51aKVNQ==
X-Received: from pjvf4.prod.google.com ([2002:a17:90a:da84:b0:3a8:8d0:61eb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3c84:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3b97025706fmr1801671a91.31.1797533364726;
 Thu, 17 Dec 2026 10:49:24 -0800 (PST)
Date: Thu, 17 Dec 2026 18:49:24 +0000
In-Reply-To: <20261214082235.52793-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211101644.1859654-1-zhugl3@xiaopeng.com> <20261214082235.52793-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217184924.1358144-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi/cper: bound the CXL protocol error dump by the
 section length
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Mon, 14 Dec 2026 16:22:35 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cxl_cper_print_prot_err() dumps the DVSEC and the error log of a CXL
> protocol error section, taking both sizes from the section itself:

Good to bound cxl_cper_print_prot_err() against length. A couple of
edge cases in the new checks:

- In PROT_ERR_VALID_ERROR_LOG, prot_err->err_len is still unchecked
  against sizeof(*cxl_ras) or length - size, so a padded section with a
  short or zero err_len still dumps all 88 bytes of cxl_ras past
  err_len.
- In PROT_ERR_VALID_DVSEC, checking sizeof(*prot_err) +
  prot_err->dvsec_len > length directly would avoid relying on the
  caller to keep length - sizeof(*prot_err) from underflowing.
- Verifying 4-byte alignment on dvsec_len (or copying cxl_ras) would
  also avoid unaligned u32 reads on cxl_ras->uncor_status etc.

Thanks,
Priyank

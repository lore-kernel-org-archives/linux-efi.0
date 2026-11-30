Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021845;
	b=axo2pxtR64up+ZdVYi02RMrZB/JnoVlsVpgrZZbVaN+uPD3m/hn0+UhMJ23D7RV2NY9p
	 19CaEwTWqj834FsdgWM9wV+X1z6bEULVEBYMOXS9zgamfd7g3fUSPEr/y/Rj9Cjm5wBVL
	 kimqUR8wg/LrYrz2m47KGc6NuJVJ7oHAakVQmNRZGpW8NJ0yUtMGqjTiiaLfJLt3xD+5J
	 6bkuZo8J9plnPoXKyDiGGi51iLO5FHsilswXBH4yFlz9aq2YTRWwzxrQSzfQg8YnZ1wHs
	 Sjt3PgrjwvmK4YsDxWY1Wp/5h711ovI/4cv7BtWXdZB0OHbtCxBQVKfU7ej+8kroJFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
	b=cVcLMyoNPEzsNp+rj6MxaEwz0UsqWWT+MhhzApON3eL4wqCs0SzWHxhqHoHJFfjqdUcp
	 wlV1L545QlKpgOKCI/Pzjm0l6JW5aMMFnox/UM5HzSSGuHsiCcW6MDEb4lsc1Y8mpMbzE
	 DD+2aQD6OwhaRxxRqanz/cu0FUwyKBMQ9dwVdkaHYwDDhFEf0l2yu9Ct+sLlOKt6mdMB8
	 p0pQN7P8S+VgsMdv4735SNNIVNBjRQpGH3n5Z4jOtTZZCFsilO4Hm5yrDpFzzqSH5vzBS
	 Vc72CUV3x5lc/sZWMYpVtGXGmEGxrj5F3+6MuDYJooFIosYncCsS8ERyElWvWOk8pWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orQlb8sQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4DE606A31C
	for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 06:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4DE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orQlb8sQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38644aedba1so17052981eec.0
        for <linux-efi@vger.kernel.org>; Sun, 29 Nov 2026 22:57:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021845; cv=none;
        d=google.com; s=arc-20260327;
        b=ZW6Orah5wV5wHL2WDZJ8PgMhuTR3x8Ka0qlv2DQjl7G7lS9MSNg5lC8GRp5FQA+ePT
         O/YckqsewnB2hSkxPk1O8qZw7fGytmaTIlZjJaIHDP4aXsopchAnYSywbWgZ/yCyt3Gs
         8XRV8cAz8TpRsKeusNDno7zGdWzYIIFxMFIy65WR3qN1pHuPiXh4HoIy8n6BdoC9UUt2
         ICnvAYwZBCdr7SrF7hgMUBRy+zZAM/uyQgODN8GP1m/mgV63Rq27kj7drxozV2xNJr5i
         zd03A8RD3buiddHmQ0hNY2V5ihJpsysJF/Lu+XizARljcfOfS+lVYX/uHHWWDddJChzP
         zVug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        fh=zw2aJORS41R5ql2jtC1v1+4UrviZ4uKaj8Tlz9xxE5c=;
        b=SFZ8ci7MnJ/gMA8pSoLtavNsRCrj9LEvRrOY5dTQH17QgjdiY0yv0TXqZM0yj9DLe0
         oFm34GNSqW1XNrJXLacSbrnmuJAyPDr7oLhwlSEgtofMGyWhgyuJsIyOUQjykycFv32E
         QjYKnDdX1B24i34eXN9tJFK14SytW2fzQhk4dtJgSG2p7aGvilfBnAThcf5MgzgIoKYn
         oPiqH/dd65WBWZLTld37O/UP0pbqRpy1ihiAgJwGP+gtkUIzbT6d9vnni7gHCtGPSXGI
         0RESLrlGPL57QZ8Y2O4Z52YH+9pPAGWGXrupczmbF7iZ75DuVkTqsAlzXKpe3RZ+ODCq
         0e9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796021845; x=1796626645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        b=orQlb8sQxGSr9YrHKanB3jM6uaez5RS1uh+t2i+X1wNW7bIhyMxnVEeUvRbukkdDTp
         DiSjRVX4EhCydro+cB699sfjOQ1OiEMU02P5kQhK6Q3tgAnTmg4L5r0LmmPCUz9bcr6h
         d8p/frIe6Fu0+Um8RRDo9QVBycsqu19RgONzPxcHJSt4gpM3NI5/yfAiePk8b26MdaGz
         SrCcls2D31UTWMRtruns/oWCJSuMeQVPqzOlVmABeZpRQoVEcu42SxH8K99R5x27Jsoo
         wvDroaSEx7XdAFUW3wDaQdohQaQ4I6ZI0BxC3hm6w/y+9JmBDxG8YNC6dOXz1nfJFQzg
         xbuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021845; x=1796626645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZjOL3BZtBpjrJU4Ae/XpU25/w3kC2sNUCRx6WCoXbU=;
        b=QAlFnyeliDsH6KNJxVYQpXi7g+0KNgytYy5VPweGn0eXwgkv4lH1gOS+PuDlaXc3oV
         sdPbxzSj9SR4F9MXaRUnqV9RMh/zpJ/WjmEXuNzLnNZ1F+NQ5ULUaP0hWBXMqJXnEkGy
         i+xam99cR9O1JosqtaatI6VRSdAvBx4WXDyvWZ+IjhCSlaS5GfUE00VUiKTFSkFf8dho
         KDCETghiwIjI5+jkIhoK5rHWEpixYnkuAkr3s6wf/7cQNiDzymM2+VAEGYmJLwna2fSH
         rCVv71tFZsG0ZUGxrfCatfm34hL97SUc6RCw2HskJ9zQu7fTsTMv+y7dpJGlBQwb9wwC
         MrSg==
X-Forwarded-Encrypted: i=1; AL+hErFz/aH2n0ri76uCLHdEfTmVjUJphLUzxDAhXDWCfZcL5l9n4FYpDrBjkOzNqzmj+2onBGHTdWh4hVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yJrYf0A0Ahk7zeFPm4LMZvrHUY9jqXcmP/eba5Yy9bChekuIq
	KVVA5Lm8j5TpH43ewXf5TQQUyVqDcZKbByV62qW/3V/jUXFd2Dc4/mpJFKV+pH4S/xrg0TsZvFs
	7BuqXuwBP4cL5SN8FpJqnflHJVDQZ+98=
X-Gm-Gg: AZFdTZcXfdqgQT3vuVT2Z4NWitCCLXAZt8PN0xYaqvkqwI5vKHeeX4AeONW0gNiNxqv
	gnb25bSItsmW5Uvjj3Cw0n3hcrgWZIrz+f9NZpSUV8guNZMo7RnBCoHZ5LWiW+BwOBHvqkeueFO
	XsMO1cVVq4aU41aIjiy2F5MHI8ms2NsYIH0DNclIvHEH98Uk6c0k9LWPAuJhMx7U0dzA6VrUd/g
	1P3ztU5z9OjsCvhPlilKp7jR+Ci/DZFaTUp2a7/rT0GS6RfchM6ZVWh6VIBx/mpTL+OkbAfXn1G
	5t1VBuAtNqzObEJuGSgtI0PToj97afkJC1hBW7J0GfqgcBft8+hWAEeZCH5HZmXpWNLCZW1dR+A
	sgnSCCnd7QBOSY6c2v68e+uBH2aGB12QazeSO6Cb1lpi/BwE1AaZGsrkZr4E8F3v0Q0pYUj7Oaq
	qJsaRkLZLi1uwIMmf8NYJ5qwukiBOMWdRHh5u/C6pJg9am5fcUmh0nBW8zF8IltvIuLDRXKUxAh
	e23AWLokYQtDkqudKmteTPJ9gTo
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id
 a92af1059eb24-1b5568a32damr31125432c88.20.1796021844643; Sun, 29 Nov 2026
 22:57:24 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com>
 <2026113026-doctrine-freefall-1d53@gregkh>
In-Reply-To: <2026113026-doctrine-freefall-1d53@gregkh>
From: V SS KARTHIK <vsskartheek@gmail.com>
Date: Mon, 30 Nov 2026 12:27:12 +0530
X-Gm-Features: Aa3M54qcCnk_YNny6narrKb9NC68Qs2d9VwjT-gFtehwhX4wHJ9g-Xm4U3OYnR4
Message-ID: <CAGyO31vHaQWpg_LEg4u4u33RNnCz3DJxiMZy7WfykgoX1cuyDQ@mail.gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev, x86@kernel.org, 
	linux-efi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Sure, I'll start a git bisect now and will report back with the results.

Thanks,
Karthik


On Mon, Nov 30, 2026 at 11:57=E2=80=AFAM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 10:56:05AM +0530, V SS KARTHIK wrote:
> > Hi,
> >
> > Upgrading from Linux 7.3.5 (7.3.5-arch1-1) to 7.3.6 (7.3.6-arch1-1)
> > introduces a consistent +8.03s stall during early boot before
> > start_kernel() initializes printk. Downgrading to 7.3.5 immediately
> > resolves the delay.
>
> Can you run 'git bisect' to find the offending commit?
>
> thanks,
>
> greg k-h

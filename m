Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924958;
	b=MODe3SHtAsPFJaU53fYK592acRr8EZD3CZhvBN2OZOrt6Nf2VuDHa+kbJRGzJl6Ap1to
	 ZUZDka3Pm7+oFnXhvgY9mrtOiwyVTH+Qz9UjgipawgkHTP95Qzo2d6BIZqVUYwOBlwrKT
	 iIEPee3WUONm8aUd0WAy2o+oMb5NT93d+BHwooWrwulgpPI4AD4F5ohH+Jo+EdNlwkIGo
	 UZAM8gZ7VkhKZj61XVbynZZwaiyzHVErfcGDfpfByKZ/kN79DLvczHLy4dtu2GjrEkAkH
	 IZBNfTEiQ5EdIA6dQf6KLQG58Ygn3o1OztpRTGD0sr7zlsWZwhxs7CthX43UgSFV6WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924958;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=CUAxGy3GmWuRjvnOP8zIlCanNFVzprRHuSPTDOebn7Y=;
	b=KD8kNk2P/NCLGY2KIT1MrDMsjOCQAfmI2ley0DI2ylRZoVHxETfLLxqNVdX5NdIQNL8i
	 GgcI4BS8OsMlkfU4JUHrX+Bn3xDjVEgFMgfn21CsHTk80YkijsAVdjK7O+15+vbuKTlh4
	 wh0E+9uovAWwGoo/X89isB+R1HljIz5xm+yrxiCPPSQYUolJMW4E2Be8mn0aFDUUwvxOu
	 r0MH24XweE+SHBJgoYQMY3IsclZXt6+mxzOxucnZDD0/1laQ2ofINRJOaTBNdFchWz5IG
	 q6irh1hpBvvR0e0yMhEEqpiTXYF0s6bFSzjIS/ZEVosW7Xyy8AXson/CBT3yfwf8FsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKNRnZ5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0A4606A32E
	for <linux-efi@vger.kernel.org>; Thu, 10 Dec 2026 17:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKNRnZ5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AE71F00A04;
	Thu, 10 Dec 2026 17:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924958;
	bh=CUAxGy3GmWuRjvnOP8zIlCanNFVzprRHuSPTDOebn7Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=nKNRnZ5TtzwtiIjPLi3JWS0R5PseRaDzAsKVdp60eynoyOkwDuly82jrKkMpRV9O2
	 reVGfQKAPEN5xC8j6HuCAOJZvpzODl2GsAQ5M1ssD3YpuF3AyIRbtTaoQenX+FLodC
	 bvhmwFIEZjMxNH52Jmwnz/oV4yMc1Y03t0ZVbDTdQ/yUogaq3/EV2UWimkBCtkSn+S
	 2LdjWhvOjKYlJVp9YrB2Ex/mfUv0VpkvMvAfrybGA9n+xY1GHMn0Cj4QXpgArGkpk6
	 tu6aQH8XxsAV60I5aXXQBnPBbU8tjGrVMVILFTsRaiuptOevYmQ8L4hR0t8dGlzKmG
	 AdeE++vSg5VNQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 07F54198003A;
	Thu, 10 Dec 2026 12:49:15 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 12:49:15 -0500
X-ME-Sender: <xms:F-Yaa-ZduZG9aqereVWo_QFEw2ozoAUVWfE4Yr02i636RXw5Tu01KQ>
    <xme:F-Yaa8Ny4HW6JDLz4eTH9znFUaKX1HPjlIk4D6eUqCCzmJrsRJQtYVuFZVqAUu7Tq
    naZ89SRsBT_6f35dSnRb3LMd3PWHx42uvUG5bM5rP05mMu1WsIVZJdd>
X-ME-Proxy-Cause: dmFkZTFKhrSy0KXMwYHOLritgXjHYRTwI5jOcNxfifSgHghk188Re3IIff62WwRkj0SCMa
    QbIO7EtvOq5G76UeIjxJRlepQnFWnh1RZNcGZKkwnueHTZPLpLMNo1oWsbe+ezISnT1JB6
    JtNBcXhrMIMvkrFPc/Lwemp8fknKHhOpjtktEhgCrW6US/vsRVPnA+NgN9M/nfWY8F1Loq
    GsCDKWC7JEdrl+zQsYuegtDy445Q7od3ps4UWpi/ADkL91ZBLU5RSyTCXOZcQLPnM1EZeP
    X/e7ag8w0Nlg2HsVuBqRsS6jBeqieBLjfeY7xYnJgP1RwOZFLPuk5PWqZPfnYRklpSDoCG
    jgscHWre5poBypR/B8Q7VUkjLK2Q9NNaSoMspenTxmXEiKocb0igySTPNE2RzOVXVv9MbD
    Fs7ZZ6qF5rmoMKNlhoHPenahfrWgbqM2hACAA/aFCY0YfXnRhwQ3qhX6msLLKjdJtn0Pe4
    teXfWhHMR0X6uPmbvqvIq7vyhCnuG8RE40K3nLykMyN8Ow/Ou0kWIweltXvQyZErsRUYtk
    TiXi70WqlEeVrbd4Sou0Zl2aD2zrrgCuPHVOro+slyLQ0h2W0DtbHfT5LDHq06IMjW5vkd
    Hctf45t99rPMh4XAz+Vz3SYCLSaEAuoMmmCZ8i/r6vlGOGAe4dzlIIGm6zxw
X-ME-Proxy: <xmx:GuYaa_7cA5koZRVzRAR3XEYHAH9KZBUr6NNwM0jotx_wnNtBEtYMiA>
    <xmx:G-YaawybXHn6Kc7CYliyEb6GiAQh1n1x_2JjHK2FgJlU13OBfWoYlA>
    <xmx:G-Yaax-z3j_iouo6NjUk-IUKJNF6RFpbqdQGIzlL5T-uxT_g2QrJMA>
    <xmx:G-Yaa0EIx5zvzdmZOv7McmKrDc_LwHuLoZ7au-8XrHBwAlxyK4dPFA>
    <xmx:G-Yaa7CigAfAsSO4UFdKGDSH_9SZ0dWZiJaGqNvTy66ZlNsIA3qM4y39>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 76202F80093; Thu, 10 Dec 2026 12:49:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:48:50 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>,
 "Javier Martinez Canillas" <javierm@redhat.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>,
 "Helge Deller" <deller@gmx.de>, "Hans de Goede" <hansg@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org
Message-Id: <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on aperture
 ackquisition
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 10 Dec 2026, at 18:41, Mikhail Rudenko wrote:
> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>
> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered
> earlier).
>

Why would we ever want non-handoff behavior? Shouldn't we just do this
by default?

(note that this is a question, not an invitation to respin the series
with that change without any discussion whatsoever)


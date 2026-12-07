Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656229;
	b=ttfnfPY5xerulAe7dJmOwoRCZGjSCUoXNmjWQBbXkShvLn8pLyGHUIFXUhSQXr59GcDX
	 +kA6qTSHwMSqZEoIWK2URpyDoBQhJ0Bcxzcd6NEdXmJKj7oi9DfawWmPvA7Qvu3w19hNQ
	 9g9RCRxrDlZSfnhhzExkcw4yS8XyQTWDQntqTFzWadsMtJH3UosrM+80cQdiGPE56J3KE
	 mwhsNRebZ6RX9BbAKRX0J9XJSYFFdtgcM6U4IQ2u334YlxZdy9cgZgQhSY3xOPMv/NMxV
	 BrKZ2zyQyUQ/hQVf9VVozqrt5h7oum1PSZSUioPxQAyEssg6Mgl0I6Zh4gRC1Ciem5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656229;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=E3bfmbjKfDaDy+qkKRTOGS+BXbeAckpHyiVJAEzGiss=;
	b=yPqs9MZZAPSpqIKpFwVlymUpmX9QmrM7sk+WeHeBxJVtAiua7+fbizEt39h+ngz7rp0e
	 xi+cHN/haxmwQ8PyDgWG7chKP5ai+Rgu/hbZPPaqhj+nAW3o69xymQiECJFFFDmtcwnFg
	 ZbsVer6dQTs9ge36Ac4njcYUAyAZIOffU4ggTZw3Nn9rjgg826xOtfp75oM+CsVMnRnA4
	 Dvch9o3O/5ooOqIQZjwkabz/UReyuOMgL+JUi6LCKRzDwFGqdDCjHhqcRLWXP2r/joPFH
	 FDAdmKeIV8C3HKkAM94oQGpykSChhj8cNJx1ye45No0UHlvDVefyQOJPTpr5cMJ3g1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWTKE3B+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A923F606A688;
	Mon,  7 Dec 2026 15:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWTKE3B+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844C71F00936;
	Mon,  7 Dec 2026 15:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656229;
	bh=E3bfmbjKfDaDy+qkKRTOGS+BXbeAckpHyiVJAEzGiss=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=dWTKE3B+W2ieA+R9y/bh4hyAGVdlLo2v9EWpbFJQSe2xrL7fdidM8WFjjmXyFCygj
	 ei4WY56MMsdbsPM/R1KMTZrbzMAUTxvwA4+ZL930XTOg70RIDZJ68FfP5Rv7bJ0el/
	 8WBVXq2zByz8irszuRy+l3amO5jUniv3HidTRcn9/xssWxxFyYEh5/lKGW9tgl9eX/
	 RSuVBUmXma+oc+6u7h8zM1UwSGqxXHbkSMeiHu7IdAkHV8/3OuG2BJx3oN8FWA0EkD
	 y+ihV9fN/QeY3Fd39t7i3o7Tz8QXMN9z/OU8axeIKXiMetSTNnyF8InPaYEalbDkzI
	 kHXKRSVWknFdw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id E86E81980052;
	Mon,  7 Dec 2026 10:10:26 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:10:26 -0500
X-ME-Sender: <xms:YMwWa6Q32v2_k4fUSJNOG770_Is3Y-dfjLjYUsHfBRN_2JxSZtX7Yw>
    <xme:YMwWa6ncpYJPbOVOCC8kRe_QnhQxqEKU5uZHamP8ZXHGvIUm2mxowX3Eh00-0Pnne
    e3uLaBoAL6fQVeQoXLhmxx1SOCaleuk12dkt5jYCNMPWXMUe-ca2q5W>
X-ME-Proxy-Cause: dmFkZTFDy7XST4dEIWQemZxAuwLgNVuaOPhcWqSvdt4E7+t0znBRM9XOiGEqX6aqQTXD78
    roPAWD5vCawH0aDMMsnzlwGHc3exVdhmLIhvizSJIup4qq7lJ4nFZcrwCpkN0JrltqDvYg
    8nO3tvZRAn+j/Rs86cBHPckBODKNMoa1qNEWdPLAi/IIkB43+dG8yFFkntMQtyCyVD4vuy
    MAsFRNG9bBZqkk4cd0cnq9IjXEv6ZsW2SvtZw4oZRSSvlsaKl/w6V8JU3hTpahRbsuPlSw
    LdOaK3GeUHSNWcTjtsbge7WaSzBC8vBedzRkYlQnfSHku9rN/cwLZAuZjtisOidGGs1tlN
    4JJRq+Do9Ob/X5+3E0vwE+Jp4zEN0PUl24oG0ppqywW6EUmzUP9Vorq4XFcvTxAxc1IcaW
    rOuNkUaYc0l8GPTay7HUFxHlY/k8ntZp0A6al85B9ySInrlb5wwFIY158lpl6n9kYRWyMF
    7H8BVuuz+RjGEPSztM97Q81P4hMHOW+qX/68/+1LmryBnr4NjW4oq0kE8EBnGYOqez+Zc3
    oIsKaky9o//Qg/DI7yRhnTDGLCNK8VnDYRMFkQWDx9vaKDY32LTFph9pe0jBQs2r5+s/o6
    WVot1EJ0lp5wKFHCyrgj4naxHEbxWFqVKw+MBpMS6ROCjmOu9+5qpMbcwJzw
X-ME-Proxy: <xmx:YswWa5NFvNDGfu_g-py-EjSbQfOkKxxOrP6ewAK2GUtV7S8aa4apyQ>
    <xmx:YswWaxL5r9Ta22z4btrzxR8e8K-Yqzo5AaDD6kXd853LPySQ6VOOUQ>
    <xmx:YswWa7rAtQAjssIevWzHXxSLII1DkV4x_RFlWYith0Jpmp836k40fA>
    <xmx:YswWa1NqIC6BOM1BCierOelR1Emb0-BJnQo4c8uGL_gTADDtylP92A>
    <xmx:YswWa8hqU6QLzMr0RBYLrbmkgRkY-ISDw38T5L8SQexfvKKjeUyNQ7lC>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 20504F80096; Mon,  7 Dec 2026 10:10:24 -0500 (EST)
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
Date: Mon, 07 Dec 2026 16:10:03 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Alvaro Parker" <alparkerdf@gmail.com>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H . Peter Anvin" <hpa@zytor.com>
Cc: linux-pm@vger.kernel.org, "Rafael J . Wysocki" <rafael@kernel.org>,
 "Chun-Yi Lee" <jlee@suse.com>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <0782fdc4-b930-4c88-a1d9-6a35082aa8ce@app.fastmail.com>
In-Reply-To: <20261203153018.26852-1-alparkerdf@gmail.com>
References: <20261203153018.26852-1-alparkerdf@gmail.com>
Subject: Re: [PATCH] x86/efi: Map firmware runtime regions before boot services regions
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 3 Dec 2026, at 16:30, Alvaro Parker wrote:
> efi_map_regions() gives every EFI region its virtual address in one walk
> over the memory map. Regions are placed top-down from EFI_VA_START and
> each keeps its offset within a 2M page, so the address of a region
> depends on the size and position of every region mapped before it. The
> walk covers the runtime regions and also the boot services regions,
> which are mapped because some firmware touches them after
> ExitBootServices().
>
> Hibernation needs two boots to arrive at the same layout. The kernel
> that loads the image calls SetVirtualAddressMap() with the layout it
> computed, and the firmware relocates its runtime code and its runtime
> services table to match. The restored kernel then goes on using the EFI
> page tables it built when it booted. Nothing checks that the two layouts
> agree.
>
> Firmware keeps its runtime regions in place from one boot to the next,
> but not its boot services regions. On a Lenovo ThinkPad P14s Gen 5
> (21G3, BIOS R2DET41W 1.26) the firmware allocates less boot services
> code when it wakes from S4:
>
>                   normal boot               S4 wake
>   BSCode    0x6f954000, 2987 pages    0x6f973000, 2956 pages
>   BSCode    0x6f4fb000, 1106 pages    0x6f521000, 1068 pages
>   BSData    0x68cbf000, 22592 pages   0x68cc6000, 22585 pages
>
> That is enough to move the 88M boot services data region, and every
> region mapped after it, up by one 2M step:
>
>                   normal boot           S4 wake
>   BSData    0xfffffffee94bf000    0xfffffffee96c6000
>   RTCode    0xfffffffee8eff000    0xfffffffee90ff000
>   RTData    0xfffffffee66ff000    0xfffffffee68ff000
>
> After a resume, the function pointers in the runtime services table are
> 2M above the addresses at which the restored kernel mapped the runtime
> code. The first runtime service call faults, and EFI runtime services
> stay disabled until the next boot:
>
>   [Firmware Bug]: Page fault caused by firmware at PA: 
> 0xfffffffee9264460
>   WARNING: arch/x86/platform/efi/quirks.c:797 at 
> efi_crash_gracefully_on_page_fault+0x55/0xc0
>   Workqueue: efi_runtime efi_call_rts
>   efi: Froze efi_rts_wq and disabled EFI Runtime Services
>
> Map the firmware's runtime regions first, and the boot services regions
> after them in a second pass, so that the addresses of the runtime
> regions depend on the runtime regions alone. Boot services regions that
> the kernel marked EFI_MEMORY_RUNTIME to keep them reserved, see
> efi_arch_mem_reserve(), go into the second pass: they move with the
> other boot services regions.

The reason that these are reserved (and kept mapped 1:1) is that the
firmware might access them during the call to SetVirtualAddressMap(),
but I wonder whether they need to be mapped to begin with.

Can we try just dropping these mappings?

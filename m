Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314523;
	b=TVZd6BLW510ugRlBq3NS8cq5yF5J1mVn6HgfXsAq8hxVrWqaO3ybc4DVFf5mbjXG4toV
	 puva8+yaZsvPvkel7hlrxpQDhk8BHGsHd/gLwJiWEZMMIiC0kSuu3331CI18w8u8qAsgr
	 lFBYKZi+1J/YhVTLiEnDVdyWP8higqVoBy04O+TkQOlCJF9PvaKieE43WM/AyZlZFrIU0
	 xiGUDNkOMA/UbxKQ7z8IuPqhW9NIdnyNJZ+YdgpeYf9x7W/hGkQ9Svx6LjozQywdF3fCu
	 LMUaq2R0c6nO+ikbhe0Yh+kAoNKFdz5N/Be8ZXUdkoRWuEej8uGzHmoKltsz87JS/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314523;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5slSw25mhvdeZWEPk06jMDaYXPPeRTIzF3FHrBFznU4=;
	b=SxD/Y98ijeryERmao5X8xoURIyNpPhe0IstRIrZqsschA7KatINOsGTpMMzRuOp4NCo1
	 aAkwz7TBFdjUPaAG2Ip4GnJHITaIgPd6xDDJ6JEwNetEEIzOPfx9if6qAMaR6d6vCwy6v
	 tB2Qkr6bmu5he7RYsMBr7YjQGSR2wkT4Tj1nvsw1xRRieG7gVAJdVFDDKuhB3hch6v3Hn
	 Fkht+5G4rjVkni0tfjRhQquveDi3ZcF2Z1kxNSezm1FIjXLuwyYKSItvNGEk8ZHJpwzjs
	 +DuSMvN/mChusUFA9sjEiM4Kyh+0rLqiMPXisLPO4SiLvBNWUCsRYhVkN780jYZddCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQWhuKny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E94606A336
	for <linux-efi@vger.kernel.org>; Thu,  3 Dec 2026 16:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQWhuKny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E1A1F00893;
	Thu,  3 Dec 2026 16:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314523;
	bh=5slSw25mhvdeZWEPk06jMDaYXPPeRTIzF3FHrBFznU4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=aQWhuKnyiq6Uiqbynz2eyhfI+OatBQTNLKIo7AfjvFWms+49l1FCkf328k++CP7QQ
	 tDcSX7qdI7penvZ2gRbiF0+RBsHxQ7thtu3ota4nIAUCe9JnInFs8NOxp+f2p+kvd8
	 N9irncoReiUWfAuzgn4W0elau7Y7pTUZ+ySPV9UlyIBNSd9w2oGzvUGYJAUuDYPYae
	 GcFzZSsVcrDAlrYvxCMQ81siQ4g/6AB3PXe27ffUX/lboSq/T7hiz7HgBqazrASLtj
	 B8UHWXQ6xXrkj42yDGM4BdNa+fMnkXBIpECfLFA2YdCFo324sUo4GeAyAjFJhYtEZE
	 1KG5Iw63tbbtg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 355EF198003A;
	Thu,  3 Dec 2026 11:15:20 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 11:15:20 -0500
X-ME-Sender: <xms:lJURaxGPD-62RBiwUuvehRoksHt5HrMSDbLtQuXkBAvSpqxUCe2y_g>
    <xme:lJURaxIEZNSR2SAUQoAThVjpV2KOIRsHcrOWNz2OcXgFMG7ooNnix0Tp1j0UTzbJI
    2XRdlXRlxbHT6y2QbpQzRyf05tIYENPi6IwHIRsMWbuyOdxGZWPhhyx>
X-ME-Proxy-Cause: dmFkZTFG6foWzo6yftxjdr265sX7MnV7kNxbgfEcq57JkbfF7sXvNHT21Y5jInMb92KhQh
    qZuEmoeMHUHqNw/RtNT5GQfpJccjiYcBNxmzhgbAxxSLJQuJUvpLYg9O3Z6Os/dPz89OCF
    poSywk8NMDk4pVSt7Nt5XALGZMuuvr74lzaw/uL2wcXYLg174gOG26E5W/BRNtjNmzRuu0
    //vQPM2HIM8mwETDY4pcFO65KZQ/H3cJCIYmbEdkZTFXN8SKebX2WAAByboFixIxlPcyjd
    gh4KXwhGXX+ZGNLz8pDMT9nXiIw4cItDj8SH7zg14L2kAXxB7fldvWpSB3XrAZF2JZmXCg
    JKB/cQCs0zr9n3Zgj6JiqfVCWll7H4dsxsWmjwhZItauel9DeslDmxHRktcmQsgWkbsdPM
    QbCpT1lpGGl05fCNJ7Wm2iUFqplnQCsNZz8RUf55pC4rWch1tT2qgOQUsPRhDRzLokkqCk
    //kY4vABGiMzh1rIdG5Bel1/zozlNeO+JfwzFCEHzvuyEy6UMIO/Qnha6atd4dpNcGVbMs
    xj1/eswQ+pwz0nr8wc8b7exqQKnikin/tmsTG/3N8UmfFGKvIWnXG40kBEqGGbwyEJqwsq
    UH5D80tWAoWSEoTMRTsV7HLLBguVk1g4+H08Gp9Td+Gqx3E15VbWcnRltbig
X-ME-Proxy: <xmx:mJURa_XmhAviwRolSVl5CwTlOu5ycVrYXn1XP_QhTlHkJxtv1nptPw>
    <xmx:mJURawpqYQgnowDciiXvEXUuCPVS9lazOvC0w1KJ9iH917PNCzNOww>
    <xmx:mJURa0d_Y4gi2KADr3BqyeNAjSgtzVxWXvjwWx9CYRZSJyKqozRyMQ>
    <xmx:mJURa2F6DX9IwgJpvYJEev1t0n88RqMrchj2TANg15x7OsDwl_bSHw>
    <xmx:mJURay1I9Ho5RHzP0nVlds4-oTyMUSHd0j3v4qIOsJGumA7uFo_NLnDl>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 31435F80096; Thu,  3 Dec 2026 11:15:16 -0500 (EST)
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
X-ThreadId: Aiv10jouAmtc
Date: Thu, 03 Dec 2026 17:14:55 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Dave Hansen" <dave.hansen@intel.com>,
 "Pankaj Gupta" <pankaj.gupta@amd.com>, "Thomas Gleixner" <tglx@kernel.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>,
 "Marco Elver" <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 "Tom Lendacky" <thomas.lendacky@amd.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, "Mike Rapoport" <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 "Karl Mehltretter" <kmehltretter@gmail.com>
Message-Id: <fbce8196-0017-41f6-bd3b-c21a7bd19339@app.fastmail.com>
In-Reply-To: <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
 <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 3 Dec 2026, at 16:20, Dave Hansen wrote:
> On 12/3/26 03:35, Pankaj Gupta wrote:
>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
>
> I'm not sure folks are going to know what "mutual consistency" means.
> *I'm* not sure what it means.
>

I could explain what I meant by this but I suppose that is not your point.

> Why don't we just say it can and will break things and stop there? If
> folks want to know more details, they have git blame and the changelog.

I'd prefer to refer at least in some way to the fact that it may not be
possible to reconcile these with descriptions coming from the boot
environment. But I suppose even mem= and memmap= themselves could be
contradictory.

I'm fine with reducing this statement to "this may break stuff when
used incorrectly"




Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119947;
	b=dzpoej48KHfVlvC4gVlsof5okqHjh2XCLPUUX0zhyN6GfGXo1UAYnZzdNp1rCvCon935
	 6MpcBZv1aUlGoUPbqrvRyrGy8+hhElZkIMDLP5VWb42imJ7vi9FSLkV0VOTu8R1JRcgVJ
	 8IbKhXV+1/h2EDgWSyZhCJT/R4uRS/Z0bpvatv86aZAclKnc2VndzThFCARcp9x/yNwcq
	 AZbRJL1Re1+R2wXAJLFf5B2DMWEmUQrLXg8U/74rD4t3/zs59Q2641MF8rsfz9RhviGeJ
	 FYvF+MrQ8quJzVvCK9jLYf8YEL+zaKhPMOw24c75uJOuQMT1HMbtgBJHcxU3qLPhPOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119947;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=+3qVd8Ui+waHhlJtAxrTO0C0JdPIV2K/bXcSas3bbyg=;
	b=QjZXUbvD3KyJcFDMlgNaKf4zM1DB+axCdw6gp79QY+7LXIaZTEBJnx/JSWObqQl4hLBI
	 g47OZaRi42Yi/DPHkIdJHdr63FFOVylIfEAYXs/S+M0Lntzu4Vpz7tNOpXKzQN1sHXL+X
	 h0uArSlCXv6loUWJNGDNADQbjuP0yhCESTedPrnqrk8Wdswc/ysSRTcuWhnLK0748PPXY
	 L+eGAYRqlzl93/ZOcdSUdJUI9UpvCR64CNKV29hcMea6O9OmePuzgAslN9kIoT68tWcqL
	 gaaGjkiQpzlI0PTO3U8j4NFPgfF9xZUsd7WFlsU/TzFyVHkeWqV0FYFOwx31o8AI5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JykTgRVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2144D606A325
	for <linux-efi@vger.kernel.org>; Tue,  1 Dec 2026 10:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JykTgRVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60EA61F00899;
	Tue,  1 Dec 2026 10:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119946;
	bh=+3qVd8Ui+waHhlJtAxrTO0C0JdPIV2K/bXcSas3bbyg=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=JykTgRVgDTG9Li7qJBVrhn+twaqbhqx2bMyKnzbmy5lBUbfPsCgYYTC/7fsiRlue3
	 yz0Yamx+hbG03V7yWiAj9zsL2u0EzDK6J78zOk/I6guOIfhcxYaP4XUW1WKAByLb/e
	 oDhfGSU7phYP3OiSWurO8FWW44jrihZaUe+OwFj8zmgFD4i0448wwOl9IV1knFwMQN
	 EVutFDi5Xi+ApsxjYrvOib2sJj8vK6dcQXf2vVW/2VKUpa0kGOB7d0Cbq5WJhC/Cgo
	 fCarzrMn48FyMQUL5OzYG+Jy58e4CSsNfQ8wLK7s+l0GPobFGLGD8haBCKFEMEd+ac
	 7a5aHyU0X2gGg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 89CC11980047;
	Tue,  1 Dec 2026 05:12:23 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 05:12:23 -0500
X-ME-Sender: <xms:g50Oa7mI2reEOUTdCuqu5cSDEiOl3bsoFbexg4ZNLhi9wvFZModauw>
    <xme:g50Oa5pA_fJx6b5A5achm3No0GbXnJVibhE7EjoKRdaW1vh-8ogUS7DLyBgXGQBKZ
    ugbWM9JougaqDcY0dPqd4sM5b3sBxFJdL0-FpSuz_k_sJ7Yay-pYPkf>
X-ME-Proxy-Cause: dmFkZTFA8aLbbg/dueBudmzY3vFhyBs3VShc/xMsiCZxtZ9dwKr6NlQ5eKjTT4jrb1OGsK
    cLCia2PPvyzaxO3gLUDm2LfFwtyzqd+2h+aqQfyJT3yaIcaKPFIhbpNDGlPm4RttmL4ZbU
    2FJADq7yeBOLwptKzrmTAJksxKj1Tcjp3xRvcbBmCYw2rMcHf+3v4TdQEBOBEM85yyyYmb
    LF7X+i+htufc4sOvyORfsH8ZslCZqzPZUeZuR1vqsk5coRHwaM4m2NRi1yuiRWiUEmZ6v8
    gdSh+0+wOHFJl+rkRmWRbaM3l22pRmPnBUJ2/TceffLbGw8G85vmafao6z5IX02YoUvbpK
    SkA+8T9NAzzOJ3jsHIdez7cegEk6sONe+3OV4/GWLLjwqZyqh5ZqRaYXYey/ix7EGrd1JC
    1W51Fjw2NBurM0n9N5CeiIU8B/rt8ij9wZbtQN+k0YSMgpyqOrFNwaIj3tMZllOk3v1Ls6
    i8N1VLSrJOlESLms8Sr4dqKOMoLmeDci60gQz+mEbERRI3hJlo0XE4Uz/c+1QIiBgSesPV
    BGT+6P/GwoAo7mRv2MsXRJeD5ZbuiObdFUtJAeNBmQZqpQOvr7qA9833hZnF/8qnCA5aMn
    QX82loMddBQNgdYxQrqM00nznFd2K1EAL9wyst5MHafALzbzx9uv1FIiHISA
X-ME-Proxy: <xmx:h50Oa77v-EkwVW1o-Zsa__iRC70b2La7j867n4sFYQP51CohuNOhfA>
    <xmx:h50Oaxfuez3EX8XIBWN-1fkdwYGuXfMNvp2El3XNXdU7JCuZkJTMBQ>
    <xmx:h50Oa7U4g00b3HODfdj8BpVt6_GfQzKN9QmOaDEVQHscXUmLrGvSTg>
    <xmx:h50Oa2UP-EoRKJwfnqc1WPETpIpdDtMQ4Yk9gRRA8GBPiMTh3L-e1g>
    <xmx:h50Oa0Tn6yOOxX25NYRN9sc0SjzHMIFbZ3i0pAPYoSqURxPjGjKr_vaR>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6BD0DF80096; Tue,  1 Dec 2026 05:12:19 -0500 (EST)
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
Date: Tue, 01 Dec 2026 11:11:49 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Mike Rapoport" <rppt@kernel.org>, "Pankaj Gupta" <pankaj.gupta@amd.com>
Cc: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 "Arnd Bergmann" <arnd@arndb.de>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>,
 "Marco Elver" <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 "Tom Lendacky" <thomas.lendacky@amd.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 "Karl Mehltretter" <kmehltretter@gmail.com>
Message-Id: <57eebbdb-6ef2-4bc1-94af-20d36eca005e@app.fastmail.com>
In-Reply-To: <aw6cebqic5fw57Uv@kernel.org>
References: <20261125120301.223907-1-pankaj.gupta@amd.com>
 <aw6cebqic5fw57Uv@kernel.org>
Subject: Re: [PATCH] Documentation: kernel-parameters: memmap= and mem= in confidential
 guests
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, 1 Dec 2026, at 11:07, Mike Rapoport wrote:
> On Wed, Nov 25, 2026 at 06:03:01AM -0600, Pankaj Gupta wrote:
>> In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
>> memory bitmap before the command line is parsed. memmap= and mem= edit
>> the E820 table only afterwards, so the two no longer match.
>> 
>> accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
>> touch a memmap= hole, which is not mapped, and crashes the guest early
>> in boot. TDX accepts by physical address and does not fault.
>> 
>> Making the bitmap follow these options is not feasible in current design,
>> as a unit cannot be half accepted. These options are debugging tools,
>> so document that they are not supported in confidential guests that use
>> unaccepted memory.
>> 
>> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
>> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
>> ---
>>  Documentation/admin-guide/kernel-parameters.txt | 12 ++++++++++++
>>  1 file changed, 12 insertions(+)
>> 
>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>> index dce9b8f3ae98..d0e9a2c7dddb 100644
>> --- a/Documentation/admin-guide/kernel-parameters.txt
>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>> @@ -3930,6 +3930,12 @@ Kernel parameters
>>  			in above case 3, memory may need be hot added after boot
>>  			if system memory of hypervisor is not sufficient.
>>  
>> +			[X86] Not supported in confidential guests (SEV-SNP,
>> +			TDX) that use unaccepted memory. The unaccepted memory
>
> Pardon my ignorance, are there confidential guests that don't use
> unaccepted memory?
>
>> +			bitmap is built before the command line is parsed and
>> +			does not follow mem=, so memory that is no longer in
>> +			the memory map may still be accepted.
>
> Do we need the details about the unaccepted bitmap in the user facing docs?
>

I don't think so.

Could we just document that things like mem= and memmap= are best effort and
may break the mutual consistency of the various memory descriptions provided
by the platform firmware?



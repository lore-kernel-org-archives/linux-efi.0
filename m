Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662065;
	b=lQelMjS1naJNRjMUtXbrI2l6sXPX4O2c/1VMVWPdIRw7dnGFzDKCRuqLBEGSEToGTGzz
	 1J+6DuG3J3UXeC/GKt+Tt3ixdZntqeVTPhNr8FJevhEGHsophFJPJqE0hETtlAqV2Pkpm
	 tj0R91bn8w+nYZMjptEX4w9CYmej6i9o4UOdle2b8Zh+RC9Btvo3Rt1AGZM+NpBzWw/zA
	 f5JLrbJK5qSFMhzCGnj6JFH5QST4Jla7VnsuM5KYidT773qqXY/ZcicLaRe7l4JaayRcx
	 gyQ2MKXE45mYlDCrzawrtd+QVXTibdxUldzYvRdwvDnecNHXB4o3E1ZwkpgQ9LmexzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662065;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z4FcDJxmOE1xSw78M7Tn68lny3obiR86tyBeiG1/Sqs=;
	b=Ppcx1nvYMDVf94KsVvmUEa0GM5394kHQoHrYhnqj4y3Pf64yBh+pJkf6KrJXWXKCoJlU
	 E8j75T18GuKstTKqyQqom92Y5XYuc9qoZTKk8pMnyOsWtdxIvOur50Mjguk9c/HWXrwl5
	 4OlXC3/cJIAYPQQP/qOTfD6u718jYeyq2bhNaSmjsnM9sEariHzQcaEoJvI4eIrt4L3OL
	 QSayKSKFMbSOxOm9jeg728jbYwywo4kXGRnToS32GOTLYuA19BrJzJuVNbdWk2bBSmwEP
	 Y0Zz0sGGYkqwTnuCCVvaJvCI2GCKuZhN6fvz9kclHLJ48nBE/s1zubpr6L87Rbo25pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFNX4kZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98669606A31D;
	Mon,  7 Dec 2026 16:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFNX4kZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7811F00936;
	Mon,  7 Dec 2026 16:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662065;
	bh=Z4FcDJxmOE1xSw78M7Tn68lny3obiR86tyBeiG1/Sqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lFNX4kZrSssKWCGb+m7caeYqDkqxqyyTCRTJD9sQueXx3HLYmZCVZk+8gm52oXxOV
	 m3/epMVZz6J07BSOj3yeGJlmj3U3IixLXLB3PqL/zr6gZOd+rFRVNMyHmp+ZZrYYFR
	 LTexLV0h9JzH0o9LpFcFcjxSHlykQQmZqAmxQ99sZk8P2tOAxaUpE6okdIXHmTa+68
	 n0YSHjHoCnPoFVqZLf3jaEkTwsDbe6NbLKHA6T4xYqOavDOmr6vZTKTYWiRv+nn6Yq
	 cForigfZF//pjeWIXtlsTk8ls/xzGeCmqZOo1Hl2DUdQ7fBzKskW20QDlxbEDf7D1E
	 24mHHrW6juRCQ==
Date: Mon, 7 Dec 2026 18:47:34 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pankaj Gupta <pankaj.gupta@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
	linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dave Hansen <dave.hansen@intel.com>
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
Message-ID: <axbjJir3exX238tK@kernel.org>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204105341.252273-1-pankaj.gupta@amd.com>

On Fri, Dec 04, 2026 at 04:53:41AM -0600, Pankaj Gupta wrote:
> In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
> memory bitmap before the command line is parsed. memmap= and mem= edit
> the E820 table only afterwards, so the two no longer match.
> 
> accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
> touch a memmap= hole, which is not mapped, and crashes the guest early
> in boot. TDX accepts by physical address and does not fault.
> 
> Making the bitmap follow these options is not feasible in the current
> design, as a unit cannot be half accepted. So document that these
> options can and will break things.

I'd make the changelog more general and bring coco guest as an example.
 
> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
> Suggested-by: Dave Hansen <dave.hansen@intel.com>
> Suggested-by: Ard Biesheuvel <ardb@kernel.org>
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>

Other than that:

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>     v3:
>      - Say only that the options can and will break things (Dave).
>      - Move the mem= note out of the x86 part (Mike).
>      - Mention that the other memmap= variants are covered too (Mike).
>     v2: https://lore.kernel.org/all/20261203113547.250526-1-pankaj.gupta@amd.com/
>     v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/
> 
>  Documentation/admin-guide/kernel-parameters.txt | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..a8617544b225 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3915,6 +3915,8 @@ Kernel parameters
>  			 the hypervisor, then assigned to KVM guests.
>  			4 to limit the memory available for kdump kernel.
>  
> +			This option can and will break things.
> +
>  			[ARC,MICROBLAZE] - the limit applies only to low memory,
>  			high memory is not affected.
>  
> @@ -3971,6 +3973,9 @@ Kernel parameters
>  			Example:
>  				memmap=100M@2G,100M#3G,1G!1024G
>  
> +			This option and the other memmap= variants can and will
> +			break things.
> +
>  	memmap=nn[KMG]#ss[KMG]
>  			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
>  			Region of memory to be marked is from ss to ss+nn.
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> -- 
> 2.34.1
> 

-- 
Sincerely yours,
Mike.

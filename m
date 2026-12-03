Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305239;
	b=xv5ZGZEgBYnwXZXTtr5Z4QGc0GKXCJQRiySQO56udgGLNJh8QzwnO+WsalG46HDY32IV
	 EG7XcK1TfUiWMyP2dKmohSZZtx/RAGtHCc+Mje5TuuBTAVptB8VEACMqED0vqm0PPnMW9
	 TuBvaL+Wcd257l3v0FFMMdPJmd8PzIxdGvExM+bkRax+C0QRbf0W+SPwdimA/att2Le4m
	 APFbM40+jYB/DxBcnpw4zV4RmKbWwCagR4XfkNzxpuCdZpdc4jp7MzTVRFFVxq+61WOzW
	 tD/FecZApnSngX0g+7Q7QMgrAaIIuAMaDe//OoMASPbJ+jfskFm2QIeRvLuYwME+q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n0y6V1MmnVusAFACdstj5d+CgJEpAIAtlI3N9KG+zUc=;
	b=O5waKnlFROnfmynvHMhwnYxAXKJQH5A7m9uy/s4jQqmcdkquUmPGU8NyfYAIN7FL2R/m
	 aGztZEIZW2Z8KC12UVkGFh16q/TsRa1flDAaAW7Kfn3q4du6EsHuCpKE2YXePlpnU7zfD
	 96Nloc8CGKzOEHjOePx7w6cHidfbqHBR9Ibd5GVr+2qr4lOj/zwyEQ1Y4+kooOzM/1uvS
	 AB4ZOxRyywx7/FauSu+AFDq6MYTYUBzulxGSH+lXqaODaEIAofDYggH+dtvA5BUg49g9D
	 Uo8MrRmCvRkX0ln/W2k3wuVtSLpgwwRRAvQ9RxHDHMlYZN4buzfJ3mlqs0Vhaozoyjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjE23RSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD68606A32D;
	Thu,  3 Dec 2026 13:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjE23RSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54F81F0089A;
	Thu,  3 Dec 2026 13:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305239;
	bh=n0y6V1MmnVusAFACdstj5d+CgJEpAIAtlI3N9KG+zUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WjE23RSdun1I/d1W9l1jz9yWrzMvRCfGAt73Ym4HIieeGkAKpafHq7J4PTeWu2JCV
	 Cx4+fpIieK3dQKTDSJWZEEQT4vqF11BBMsNuWxQ5OWbZ3KiLZX9hO8K1JptXrqaBKI
	 k8mNy9vUhPv38nXHljU5gHgQqWCgPGhI22l/ma1Vq+UG3HExQizvcayXD6A2MtwHCS
	 Vc/vr+zWj846wg/WejcsltTvAKG1jWeA8vmqZm/AWjmhGfXQ6VKZXI2N5j6wyqOPLt
	 s9KtK5INN7fheoKD1UA+dqS4jvUF0w7kXX/w49t5E2mwFOj0Mc9qfFhTrz6Nj7Pirw
	 JDJkI3M0IFKDA==
Date: Thu, 3 Dec 2026 15:40:28 +0200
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
	Karl Mehltretter <kmehltretter@gmail.com>
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
Message-ID: <axFxTGjnrzmpWVLx@kernel.org>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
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
In-Reply-To: <20261203113547.250526-1-pankaj.gupta@amd.com>

On Thu, Dec 03, 2026 at 05:35:47AM -0600, Pankaj Gupta wrote:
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
> options are best effort.
> 
> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
> Suggested-by: Ard Biesheuvel <ardb@kernel.org>
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> ---
>     v2: 
>      - Document mem= and memmap= as best effort, as suggested by Ard,
>        instead of describing the unaccepted memory bitmap.
>     v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/
> 
>  Documentation/admin-guide/kernel-parameters.txt | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..9636e662fed1 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3930,6 +3930,10 @@ Kernel parameters
>  			in above case 3, memory may need be hot added after boot
>  			if system memory of hypervisor is not sufficient.
>  
> +			This option is best effort and may break the mutual
> +			consistency of the various memory descriptions provided
> +			by the platform firmware.
> +

I'd move it out of x86 part to [KNL,BOOT,EARLY].

>  	mem=nn[KMG]@ss[KMG]
>  			[ARM,MIPS,EARLY] - override the memory layout
>  			reported by firmware.
> @@ -3971,6 +3975,10 @@ Kernel parameters
>  			Example:
>  				memmap=100M@2G,100M#3G,1G!1024G
>  
> +			This option is best effort and may break the mutual
> +			consistency of the various memory descriptions provided
> +			by the platform firmware.
> +

And here I'd mention that other memmap= variants are treated the same.

>  	memmap=nn[KMG]#ss[KMG]
>  			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
>  			Region of memory to be marked is from ss to ss+nn.
> -- 
> 2.34.1
> 

-- 
Sincerely yours,
Mike.

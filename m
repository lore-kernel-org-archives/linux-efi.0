Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928318;
	b=eGONwmY04xi9SP8EFtQQ+TvmvlJlybN2sjgpZLriiVsecxpChIZ5sQYF4lcu4ci6gkAJ
	 D11gJjO09rllUxRFqulDfpwkIzDqbgShuxYy/9RbhXV53fudGueqfDCB+S6pE5g2y884n
	 tDQSeYE5uBoqiNsFvWHiq+h7QnrAB6SgXpHzrED6U5r1pYT0ew5xBdSOxoYMMFQzTrfBO
	 Qp1eKzUnsUPClJO8bvOx6n30vEQZrI71RPW/lJ591kL6182vBzjCoqCnIpJX1Psc+TA/B
	 Xz8u5EnqyKUF6KrLLxOQ/VC8srjsa1jl9NCBOVHJp9woGJk2SlvLyfUDd3GicBHomTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rOo2rxHEMfamds8INqIeyVuOZeUZGNZqYMbwuAPOBTA=;
	b=HiVbS7nD/K8ZDiFa+Su8jvPRGvC4FGylNSySaRcnRgG6JGR78Nhgd5HM0Pe0xbIkvCjE
	 cv99cAnlC6QycMdj9e+0sUuD+bd2+qwNn3rP/eZH5JNWoYdZTIuQ1ymiiVgdn6q3DEc41
	 AUzstHaIvFYQz6E4l0+Za1NBisvPcf5UcT7j2/3kz9eptTqEZvJYnxRzwJIdZVE92zI1U
	 U89NmWiJCM9igeozggaFfX7Pj1yWEvGzRoaKk9kvLfVVNdPgRwMjSYpnICHyszOk67s20
	 tXnKmznvvO8sbFX+5yeQPMKbF89jOm8sGc/Fkh29H6bc6fTfJFlMJqh/vs56y5U1WEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=o3+dh1gf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B24606A327;
	Thu, 10 Dec 2026 18:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=o3+dh1gf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC861F0092B;
	Thu, 10 Dec 2026 18:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796928317;
	bh=rOo2rxHEMfamds8INqIeyVuOZeUZGNZqYMbwuAPOBTA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=o3+dh1gfISAlqzJAWI9gt+BTFwnO00hrzG1bRSmjtBDaoWkir5ZsYFCQNNlpi1nMy
	 5UBeuFt4+eZ0S2QdcTqTQUg5hJS+D/E1P3+A5jiShTWaWNOY4asgiUCSqwL1UsHw8N
	 VXg4DNtAPfXUDWh8HUjvs7afacGlF2VIIW/B7VuM=
Date: Thu, 10 Dec 2026 10:45:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, ljs@kernel.org, linux-mm@kvack.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, jannh@google.com, pfalcato@suse.de,
 shakeel.butt@linux.dev, oleg@redhat.com, kees@kernel.org,
 peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org,
 tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-Id: <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
In-Reply-To: <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
References: <20261209214808.21440-1-mason@kernel.org>
	<5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 12:54:13 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> On 12/9/26 23:00, Chris Mason wrote:
> > Once an mm_struct has more than 2^32 references, mmdrop() frees it
> > while it's still in use.
> > 
> > mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> > Files like /proc/<pid>/mem hold a reference to the mm while open:
> > 
> >     open 2^32 such files
> >       proc_mem_open()
> >         mmgrab()               /* mm_count wraps back to 1 */
> >     close one of them
> >       mem_release()
> >         mmdrop()               /* mm_count drops to 0 */
> >           __mmdrop()           /* frees the mm while it's in use */
> > 
> > The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> Yeah, requires a bit of work and quite some memory but this should be possible.

mm_count is ____cacheline_aligned_in_smp so this won't grow mm_struct.

> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> We should definitely CC stable.

How come?

It seems pretty theoretical and if someone is permitted to open that
many files then they can blow up 32-bit counters in vfs (dget(),
mnt_get()).

Unfortunately systemd went and set /proc/sys/fs/file-max to LLONG_MAX
so there's no protection there.

> commit 44926897b6c21a5fc2ab034bf0b72d358309655c
> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Date:   Tue Nov 24 12:26:19 2026 +0000
> 
>     mm/vma: drop mm asynchronously in vma_start_read()
> 
> 
> Which makes this easier to go through Andrew trees. Or I Andrew defers Lorenzo's
> patch to the second week in the merge window.
> 
> @Andrew, just let me know.

I grabbed it - easy merge.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765221;
	b=MzekH8LBA5XnTjRvCSAARv27PTi2YvViUBPL+NaFcqNChekCkV1jEAON73bBsB5kH/pb
	 T1W7dmbWHG0pOJUy9s3NyNXpayQgwdtoIMfIA1GV1batoi1P0/VpR6cgbYxRdiHHP3wIc
	 96WzbBhbc/Z6e//faXCKMjQmhQlC8ZrDvbUUmn38vreR08NYhExzKwsC+vrSUSw32SD4J
	 xJ8K3JPq7yfaBGs2HB4IkduSjmAzhTduZ7/nAxOPLdgDFlneeQ2ze2jmm68KZpp9BBeIu
	 fqygX2UPjr2h8DJ8D34Bmqgh2Z7V7ci/Y8WFrz2YBQYnP/5jISXkWeIQGQ+vN3s0XqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sHPKNTxHxAuKr5jEcrZFhSmgttFFuzIKgOvburPOYE0=;
	b=gFJS9dO2S3YluXplALNuIg3vFzaOy8xI+rbImN2eeAJAC0fO0rF1iuBJzPv+sMBzYb7s
	 QVxADuSebXT4f61EL4iyq3gu5CUtP8YMfat/ooxNsFc6W/bAdwtC4TCDsHSO8dvzPKNHC
	 5iOq1FjZ0AvyamfERT7BlGmt9fSjR07l0RuD8TqHE4eVg7i09XCmHZE/0Rj3HsAruOhn9
	 OtxMy2aPerOPv7gFSpLkhLinA2m89GzFibATYFqpZzy90K34tp4w/pqbVWFOH4Hb/hXYT
	 9FliDabLYWBq7xop2BycxfztIonGoLDJrm8DZ+IEXf4+Gg3Kb/iF9hifG3D0rblCTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZCCuLqt;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19B0606A32F
	for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 11:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZCCuLqt
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59df37e6bso2096885ad.0
        for <linux-efi@vger.kernel.org>; Sun, 20 Dec 2026 03:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765220; x=1798370020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHPKNTxHxAuKr5jEcrZFhSmgttFFuzIKgOvburPOYE0=;
        b=UZCCuLqtk8NtmK/viFLcb1kXnUE569SCHaKHSTaorbS0HfOfD44Gqz9yfpuK6/RBIT
         rxcAKinxZrf4zoLbiic2kmHqK5BQIPLzk4Spnw0ASli76x1/HJ93vsd9nbCkGfQxtL+d
         y2gYxKHbWQJei1u/HoFAg6ZbaRdEUOLFzsTVeBFJHNWSRFo50IfwCjj0uR8ejw/hNSHR
         4FOD8q45uM1Z7l3d7h0zScXsGSdYxhlCAvS8uIFzxi4P62fgNLMSZKCdbPXlH2OXpyiF
         bIfwt7jpVLwp7Xoep4oaJ2HRV+N45a4Qe4GogUrJmrp8XDq8kdDjQ63Sx8P4G55fIHxS
         1Vhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765220; x=1798370020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHPKNTxHxAuKr5jEcrZFhSmgttFFuzIKgOvburPOYE0=;
        b=h6TfB/vj03wJsqvNgOaJPrsi+d9nLJz9yRV3AR8Fr81Evm4vuDHSO54Qqgz2XuxpE4
         Hpjn2v6LtyDK4MEzaHKg4vBGn9isRDhyrAzEm2ZXbu+Gc6agBWx/5yoR7JJl9Vc8zyVq
         y89XCdJ3KH+znr9pAmw4DkoTfjOb+40ARH9vOarEsCPa++a7x+n5UlFpq6nbKbsH3gP9
         JjojLpzGPe6BoQoZHa0yM5T0elQm9GCRtd4AHtZs03jbl/i6O89Ot9/1nVXGNevYLEQ4
         h3+JJ+T7HU7CrAkC8DZpSmn+OchsPG8q/E0EnA8AZ/rSsv8pN6ZXFvcFMK6qqWcjENl1
         z05A==
X-Forwarded-Encrypted: i=1; AL+hErHQ4WX/wr32Ftb5Bbn1QfTGa9vhxjD4MUKTug4k6CyYAWIQMyiJkOt9tGftKcCqBKHP2UJISibeC/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6dr96kKPsw8zDqfhAfY/8oRFLuaqD+2FuylXHTlAAcNA658kK
	KSkjdw4bx3mJdnl0Kqxxu0SmCrFUqgHVXUVYbLYkXWYZyu4wIcYXh74C
X-Gm-Gg: AZFdTZf+z/mCDBeAxoquAZC4OK9YHM5ru4Q8b7p1FAWEOvEj6cVPPQZklZMvB78e2IT
	SWwndM/K0DUBbt4M3DG6+ScR+yEDkWm1cJeqCV4Pk5FYmHkQdZZHmix3lpAyHA4uvEdfkF7J/l0
	ZJrsoSqKtJfczAi+KRsVmIzoIbeEA+15N6Tco1wIeppbLUfmoXqxghRGIbqi4azC8JEb56Nj+Od
	KNd7ki8onsAzGb0bM/nE1rOuGU7dt/t/w1L1hlHaVcIbNJn20+AE/tA5SN1ES+bvHisHRq98W3n
	DSfEyrf+Zm7gAqEHhxXGyy9UjFEewsdyiVm2j69s+7Bn+NyRfBkzYUVHGK9o45OyBv8UNsTvNUm
	IiBn3yP13rZwzo8XMwktGE0eERzQLNdvm0WHStCYxufuRbPFUMi1cP8A2VzfI/7Nhde/LnqTIDG
	GSywjcsyeAZ6YcJ3iygad++XkenIOUD22zVcRi2Fj0ILROzidHOs6OxcysiOi8Yz7+gGSdaOV0X
	xTN79GQS4KTJ7wam5EkFmWdnncZefLrwuyoMz41Bd5PheBIB7/uC/ThOrRYPz/XCJdQi2bE4OKe
	aUiVdL6epTcahm7Wq0aH4xtgA7AY+L9gJsZYYVkE1aTnoVMrgO+uZq/9ulo=
X-Received: by 2002:a17:90b:1641:b0:3b9:59cf:170 with SMTP id 98e67ed59e1d1-3b9b421bb65mr1938840a91.35.1797765219881;
        Sun, 20 Dec 2026 03:13:39 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm2741177a91.17.2026.12.20.03.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:13:39 -0800 (PST)
From: l1za0.sec@gmail.com
To: Jeremy Kerr <jk@ozlabs.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: Anisse Astier <anisse@astier.eu>,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] efivarfs: initialize statfs ratelimit flags once
Date: Sun, 20 Dec 2026 19:13:25 +0800
Message-Id: <20261220111325.959067-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Setting ratelimit flags after every rejected request clears the internal
initialization flag and replenishes the budget on the next call. Set the
message flag in the initializer to preserve the active rate window.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
v2:
- No code changes from v1. Add the runtime validation summary and complete
  reproducer below.

Testing:
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU x86_64 guest booted with
OVMF EFI firmware and CONFIG_EFIVAR_FS=y. The guest mounted efivarfs, checked
that the firmware's QueryVariableInfo() was available, and created a new
512-byte nonvolatile variable before each of 12 statfs() calls. The returned
f_bfree drops when statfs() obtains fresh data from firmware and stays at the
previous value when the rate limiter returns the cached value.

In five fresh boots before the patch, f_bfree refreshed in 10 of the 12
variable-creation samples, including six refreshes after the initial burst
of five quota units had been consumed. All samples completed in under one
second. With this patch applied, all ten fresh boots refreshed only the first
four samples and returned the cached value for the remaining eight; there
were no refreshes after the burst was consumed, and each run again completed
in under one second. The reproducer below is self-contained and is not part
of the commit.

 fs/efivarfs/super.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
--- a/fs/efivarfs/super.c
+++ b/fs/efivarfs/super.c
@@ -96,12 +96,13 @@
 	storage_space = remaining_space = 0;
 	if (!sfi->mount_opts.nostatfs &&
 	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
-		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
+		static struct ratelimit_state _rs =
+			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
+						   RATELIMIT_MSG_ON_RELEASE);
 		static u64 storage, remaining;
 		static DEFINE_SPINLOCK(lock);
 
 		if (!__ratelimit(&_rs)) {
-			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
 
 			spin_lock(&lock);
 			storage_space = storage;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.51.0

Reproducer (poc.c, complete and not part of the commit):

/*
 * efivarfs statfs() rate-limit reproducer.
 *
 * Runs as the static init process of a disposable EFI-booted guest.  A new
 * non-volatile EFI variable is written before each statfs() call.  A fresh
 * firmware query therefore returns a lower free-space value, while a denied
 * statfs() call returns only the previously cached value.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/vfs.h>
#include <time.h>
#include <unistd.h>

#define EFIVARS "/efivars"
#define VARIABLE_GUID "12345678-1234-5678-9abc-def012345678"
#define VARIABLE_DATA_SIZE 512
#define VARIABLE_SAMPLES 12

static void say(const char *format, ...)
{
	char buffer[1024];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length < 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void mount_filesystem(const char *source, const char *target,
			     const char *type)
{
	int result;

	(void)mkdir(target, 0755);
	errno = 0;
	result = mount(source, target, type, 0, NULL);
	say("POC_MOUNT type=%s rc=%d errno=%d\n",
	    type, result, result < 0 ? errno : 0);
}

static int64_t elapsed_ms(const struct timespec *start)
{
	struct timespec now;
	int64_t seconds, nanoseconds;

	(void)clock_gettime(CLOCK_MONOTONIC, &now);
	seconds = (int64_t)now.tv_sec - start->tv_sec;
	nanoseconds = (int64_t)now.tv_nsec - start->tv_nsec;
	return (seconds * 1000000000LL + nanoseconds) / 1000000LL;
}

static int create_variable(unsigned int index)
{
	char path[512];
	unsigned char value[4 + VARIABLE_DATA_SIZE];
	uint32_t attributes = 0x7; /* NV | BS | RT */
	int fd;
	size_t done = 0;
	size_t total = sizeof(value);

	snprintf(path, sizeof(path), EFIVARS "/StatfsProbe_%02u-" VARIABLE_GUID,
		 index);
	memcpy(value, &attributes, sizeof(attributes));
	memset(value + sizeof(attributes), 'A' + index, VARIABLE_DATA_SIZE);
	fd = open(path, O_WRONLY | O_CREAT | O_CLOEXEC, 0600);
	if (fd < 0)
		return -errno;
	while (done < total) {
		ssize_t result = write(fd, value + done, total - done);

		if (result < 0) {
			int saved = errno;

			if (saved == EINTR)
				continue;
			close(fd);
			return -saved;
		}
		if (result == 0) {
			close(fd);
			return -EIO;
		}
		done += (size_t)result;
	}
	if (close(fd) < 0)
		return -errno;
	return 0;
}

static void power_off(void)
{
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

int main(void)
{
	struct timespec start;
	struct statfs st;
	uint64_t previous_free = 0;
	unsigned int refreshed = 0, cached = 0, invalid = 0;
	unsigned int post_burst = 0;
	int64_t sample_ms;
	int result;
	unsigned int index;

	setvbuf(stdout, NULL, _IONBF, 0);
	say("POC_BEGIN reproducer=efivarfs-statfs\n");
	mount_filesystem("proc", "/proc", "proc");
	mount_filesystem("sysfs", "/sys", "sysfs");
	mount_filesystem("efivarfs", EFIVARS, "efivarfs");
	(void)clock_gettime(CLOCK_MONOTONIC, &start);

	errno = 0;
	result = statfs(EFIVARS, &st);
	sample_ms = elapsed_ms(&start);
	say("POC_SAMPLE index=00 ms=%" PRId64 " rc=%d errno=%d blocks=%" PRIu64
	    " free=%" PRIu64 "\n",
	    sample_ms, result, result < 0 ? errno : 0,
	    result == 0 ? (uint64_t)st.f_blocks : 0,
	    result == 0 ? (uint64_t)st.f_bfree : 0);
	if (result < 0)
		goto out;
	previous_free = (uint64_t)st.f_bfree;

	for (index = 1; index <= VARIABLE_SAMPLES; index++) {
		int create_result = create_variable(index);

		errno = 0;
		result = statfs(EFIVARS, &st);
		sample_ms = elapsed_ms(&start);
		if (create_result == 0 && result == 0) {
			if ((uint64_t)st.f_bfree < previous_free) {
				refreshed++;
				if (index >= 6)
					post_burst++;
				previous_free = (uint64_t)st.f_bfree;
			} else if ((uint64_t)st.f_bfree == previous_free) {
				cached++;
			} else {
				invalid++;
			}
		} else {
			invalid++;
		}
		say("POC_SAMPLE index=%02u ms=%" PRId64 " create=%d rc=%d errno=%d "
		    "blocks=%" PRIu64 " free=%" PRIu64 "\n",
		    index, sample_ms, create_result, result,
		    result < 0 ? errno : 0,
		    result == 0 ? (uint64_t)st.f_blocks : 0,
		    result == 0 ? (uint64_t)st.f_bfree : 0);
		if (result < 0)
			goto out;
	}
	sample_ms = elapsed_ms(&start);
	say("POC_SUMMARY samples=%u refreshed=%u cached=%u invalid=%u "
	    "post_burst_refreshed=%u elapsed_ms=%" PRId64 " within_window=%d\n",
	    VARIABLE_SAMPLES, refreshed, cached, invalid, post_burst, sample_ms,
	    sample_ms >= 0 && sample_ms < 2000);
	if (invalid || sample_ms < 0 || sample_ms >= 2000)
		say("POC_RESULT=INCONCLUSIVE\n");
	else if (post_burst)
		say("POC_RESULT=RATE_LIMIT_BYPASS_OBSERVED "
		    "refreshed=%u post_burst=%u\n", refreshed, post_burst);
	else if (refreshed == 4 && cached == 8)
		say("POC_RESULT=RATE_LIMITED refreshed=%u cached=%u\n",
		    refreshed, cached);
	else
		say("POC_RESULT=INCONCLUSIVE\n");

out:
	say("POC_END\n");
	power_off();
	return 0;
}

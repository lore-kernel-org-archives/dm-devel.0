Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055438;
	b=NlqQ3BEKJnPHVJjAIoZdKXWbyU78r7jh04ArhJDprIZHNwkBUd2iAojEBZrIL+KhhtPG
	 1K/AU96sMdZwEKCAURfmn5UPSOpyVQt0adSAhXXXjDxQRAZGdJVlloExW+hNSZ3o4mi8l
	 CIsgjgTNnh8WGx8l5ixA62p64ldQFZe3EMiA4SoSaCRNwlTCHxifXDS7MW65B9vuGK/fp
	 kc6isopcg1tcTWvT2k4c35Rhs1ueXnVesQOUBHkZvZU0W6BrraRuUblCCzrKdFuxtKoTR
	 QE1xdFiI3tj3zNN7vjbGA2k/wfkgsE/OWpDaFt+1LWOcssX9R6AYWqCQwO3DBx2MFvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055438;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9R+cegIXcv0qHIxwEjkiTd1hhtUMM2qtRy0Ei95dxck=;
	b=ZHcKrnPkISBOwnAuejMW2nVc7pZyLn7C7di8VAqnRlsQdumdoUfG2w6HT9ldVOgzTfxk
	 7dFIx8QaHF5BBHVOGyLphnygOT26FmJYByXv/jmxeIRQWgfFjcVlGDXtKwEGWW6PCpOd0
	 TAGhRCYtfa5QxZsDPgKh0SV2X6BQdYiNHChmao1iyKNw+3x8s1IydImW3X1u9UCbPUPG8
	 IcNyIBWVmBDja5myrCBZJH/dggj3A+y89VF29ImrgljeoPEqHgUZtURk7GQh1cuVCFCEI
	 wQ0WORybuwSv6wSmOxh3QQZTiGYQybNIeaD3D55ghoRX9Shy5FcmnDWp0gcUxRiGsGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Trr5a8lr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.22
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010022.outbound.protection.outlook.com [52.103.2.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F110A606A31C
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F110A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Trr5a8lr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c8QcL/k7KjX9IFMtI/LWP12A1efji6LifqBffW0O+I3sALP4bSwXaNNSurJpsFLG4oNhTuqxe+sPDdMUKunv+kCLD43KsV+hoGoftiO+lV+r6NmTRC0Yb1AXfCgP58EZo//3rTr+FLomrZnifCltQZbcG/wkrAr0Wrdzwp4/POKj+RIiaCfo+modwHFUSmhN34WOoDwbXV07JSKYhG659NEVeQXLxoCPGYvtSTrFSq8Cf9G7y2r6sgtEXGAB32ydGD+rAlIxZKXGNQ+RcKTmqeGZZBB5uVZHEoroL5GnxrXkpg3TscmtriIPFZ9u+duaPNqYTIWsFhZVA98j665kLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=9R+cegIXcv0qHIxwEjkiTd1hhtUMM2qtRy0Ei95dxck=;
 b=MZrubqlxVvkwJLkHnwRGjt9whUsz+UD1VYkGWD4/WZ7bJEQgg+htOwt4V/OrVvLBo1ND6ECb5hXQmuFdw0VQLA8e8eLztsBQILuZB0vJNRdeGbL9lFJwM8f473RI4MjQAjkzjEtWGeDZ4Wa7Y13DFgF9LoQMtnJRU5wJPxQev/lrcKYQxCaa6KRudNQua0uwbxMjUb21Hg6sZQ5WPoXs8/ZAaqIDdXEG1V7Ykz8R6XHBB713YcCqwEiYqAShrZTqJvsliX45CQfomVgeInFal8NKuiRl2mwJFtbslutcF/IYs1vFRwtuQqd6sHIttbQj2/rzF0s1LF6VvM1Y2umMGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9R+cegIXcv0qHIxwEjkiTd1hhtUMM2qtRy0Ei95dxck=;
 b=Trr5a8lrSOtG0x7DwuVDZFQtP1JNNRubxknqhS5Vmpcv/VY4oSNCR2ayM35UUsWAHyEDVM5pjh/a8gTiIEyUQ2cFFf7CwReChU6bgxBum+VV+YNzXCAy4MjlsBdKGzhxpZCcgv86k/IfSVvywNcYd3Er4rR5bqTtcEeU0/ZK1ZBU3a/bW5IyNqDsm+8fQp09M+NBIFbXl/iQ6UN5D9M7UUry0JzqyuNDP1GzuvjxEL1MdRIP7EwtPW3V+cmEmtTugy8RrUz/KAe2IynZ56e0L2OcqdqcDSNe/QYkHwhkO+dX6QGdxhSG+iuN6klwGKfCxopKgMRyRPsSQp5vPgnewA==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB8092.namprd05.prod.outlook.com (2603:10b6:510:97::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:17:15 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:17:15 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Dan Carpenter
	<error27@gmail.com>, Yingjie Wang <x-professor@outlook.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH 3/3] dm zoned: fix the search for the secondary superblock
Thread-Topic: [PATCH 3/3] dm zoned: fix the search for the secondary
 superblock
Thread-Index: AQHdgOZDvE8k/Umh7ECbIAGYivpWWA==
Date: Mon, 30 Nov 2026 16:17:15 +0000
Message-ID: <20261130161714.3536812-1-x-professor@outlook.com>
References: <20261130161425.3535695-1-x-professor@outlook.com>
In-Reply-To: <20261130161425.3535695-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB8092:EE_
x-ms-office365-filtering-correlation-id: 07ae16a5-aaa0-433e-3c48-08df4efd65cd
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|31061999003|25010399006|24121999003|41001999006|4140399003|15080799012|12121999013|19110799012|8060799015|8062599012|38102599003|51005399006|24021099003|3412199025|440099028|102099032|12091999003|40105399003|26121999007|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?e3wZff1IeqP3zJh3PIzyR/7pFUwgY+qOwIfhhVQtDzaYmc0E+Ilq2DOaLI?=
 =?iso-8859-1?Q?3ICKS1McexeuvBxNKeTn8BPjPf6At8TYG3sWh1Xy0E4n/NGkArUjdPE03k?=
 =?iso-8859-1?Q?heTDaSS2W/uMTQm8GCmB/LJUjTu1KjpH6Cmm0MY9MOtpGyVJbMkYF0I6A/?=
 =?iso-8859-1?Q?WIV76QCZcQAqeY+oSyG7wkhzqopQWJz7NR4vtvapZfPfL9RA8A5xIPkFJw?=
 =?iso-8859-1?Q?Rzum6e7FyyOTPG8rQ8CDbNT91Pjn21lejMEOSDLJIms+1IHc0EYWPTXzzj?=
 =?iso-8859-1?Q?qsQz8XaY8vWX0twH2Ipv4PNmt7DcRMt7zlEmMXhOHwAv1PeEyh1Va/RJHh?=
 =?iso-8859-1?Q?IxFjzvbJzQjtjWc8t+ruA54N6aj/WdwG+Pmp2IaB9lSE6m2eLRgcvU1mXN?=
 =?iso-8859-1?Q?DNz91D9lyHyw8T+wPNGRPjR3iVdSepZ2lbgfRHK38+TF4R67+0WIDyxtE0?=
 =?iso-8859-1?Q?1l5LDBBevMygJuoBES+5T8KnytBZE5Ew/9LYH4K7mLh1+U3K2N86O388jz?=
 =?iso-8859-1?Q?eLZKkziRMHTrQGzYjqQfyTA2zv/hLqRUR52zRHtCdp2h61vuStPGcRgKmm?=
 =?iso-8859-1?Q?HZVhQ+3Fe0/9SdlaT8BWPh+HPp+dPOzXF06qdi+OzVSLaiTDmd39Vp5V+9?=
 =?iso-8859-1?Q?S5OkitvlU6sKOZ40XsCBhCF0R+XBsr+YgUEORTjjIEb34FrvrFRj0uZBMK?=
 =?iso-8859-1?Q?JzaltOs4DiZjaonWmEII32+WlMkPk+fyqTOUjab1RZjZV6vrcZERZ/jVQ+?=
 =?iso-8859-1?Q?NIkwVZNKvBDMhhTSM+MShQTVw+zobrtcvrgUB1HU3VI3GegLy7JclrFIeC?=
 =?iso-8859-1?Q?n94oUoWM+8NOIpAevmmwAPCkdRYSOcOf51x6GDxVRKSiqk48ryFZPvFgz3?=
 =?iso-8859-1?Q?hWBdNJAH7VkO0Xti6F7z2iSf6ll7EimjuAtMC6GEfKSiQ11hPgD/jpAe8R?=
 =?iso-8859-1?Q?/Yo3NHqRGGw6w/TtZpEqz+djt/i58xVG5/z8FYOkE3K7owLW+70WyscFg6?=
 =?iso-8859-1?Q?EGJ8Yq8TH42yNH1IiwJKx+oEsrtd/HSTfZljTTiCHSSVSO/pSO4R45aW12?=
 =?iso-8859-1?Q?FuWb61B88Z/7hkOFMpJXg7ffewBmGs1d9O0vKESKVAvp2Kwj8EXYb+PAkT?=
 =?iso-8859-1?Q?OZ/0WfaZKEdKGIlv9jL2FHj5nBznFIxEP7ZybFONCLfFqwH/Wh+EwWMu5O?=
 =?iso-8859-1?Q?DsHnMfPgRfKnFHcWakteQhPZ8O8T4kv8ykH0f7zjx+nMbSdh7gmHO0l5?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FcfWfwGV3bdWdp2p2RnAOOsgncgWNk/pjvaf3NEi/vXvjUZrBPVZOx0Jtw?=
 =?iso-8859-1?Q?LgaUtUv0igkDEJ0r0FeurDo3D6SFGD0uexTL2EVBP5MUUjl62hsMID3yEF?=
 =?iso-8859-1?Q?wQBzBlbBJgQ1pgyTFSoYihdLXfjdEa2GSJezZ123JWx6bSaO/CfykQhA98?=
 =?iso-8859-1?Q?W+UNwgvH/OOyHx+sQ6trT3G5c2FdTTnw21+siDOQGKrSqVFvMsjT5QpcVW?=
 =?iso-8859-1?Q?gF6lVk+JSj3jGJ0fBYIzEllueUleJ1gFTEQNDfkvFYWy2FaZF4f1uCkmBK?=
 =?iso-8859-1?Q?fa9+/gKUA27EmrzLFM/Pu6bYm8vYwHcoPvIOciPFEqI2pYHGATuuPrtawn?=
 =?iso-8859-1?Q?OanDPCOfyX0VgqXirdfGvr/PxmPLU0ZZiPEWy6kg3gbFPWm4CPBZoS0b0n?=
 =?iso-8859-1?Q?bO4O1bPZgNLo1rnjr3ofHD/V9O580banAcV2uz4udk0AnYp16DkpOjCuqr?=
 =?iso-8859-1?Q?pIC6a4Wv2h39iEUSIpZtbjQt17fOQJ9+SueR6M5x5cX36Ql/e4r+dC0i/u?=
 =?iso-8859-1?Q?WMpJwgL/73k5uWhVrsrLx6Is5ph4sF1JbBB+ON5sEs2j8ATQjm3hliedhZ?=
 =?iso-8859-1?Q?v7EcEjmNcVnzyWpVTBBtcba29NfBLEXLmthxGcMOvIWZcy1j/ZUGVwMMiT?=
 =?iso-8859-1?Q?jk4Dyf5L73oIjkBe6DQ8mWWkvJoH0N1/WU6matV9+e7bcLFVhAYQjvRQRZ?=
 =?iso-8859-1?Q?puHWdSJ5paTQnBW5geuAUaL3bNovMJGkmMN/uXd6tOah9jICYBhCo4qHaw?=
 =?iso-8859-1?Q?N5W9+KFdFLao16GYycALtfLKRF5UAm7BaKjHiG9KF4NDWF47bKG46BOoqc?=
 =?iso-8859-1?Q?wGqKOOOSRs3gjns0+beY89VhHPVLUZx0xqkaMa2n+p7UFCjI4eroFyIspc?=
 =?iso-8859-1?Q?pzFf1fnY8Utkb+rdLNuqzFnHKy5iCkfEB38lOgN+HJHzwEyNV6ols6v7Wr?=
 =?iso-8859-1?Q?yf9U2TKbsp3eoJrsoEs6caCK9QSVM6033rz1NbZ4/MWCkS4OjVRsoyV9NS?=
 =?iso-8859-1?Q?UpeoA7JHTmuZCGFxybwjILRo5dENBx4RTZzXe8NICM48Bk/XWOt4AVnD6+?=
 =?iso-8859-1?Q?EeKTdCQveYWfEAacgp4/KmHAVZCoqYWJzuthCo2EGQY0iUAbrJD8NmqiTm?=
 =?iso-8859-1?Q?6WusBy5Rd4EEXV07wFDdd7/rmaFIZ7ot6VtA8xp2nOJl+mUlrqBrcIu71W?=
 =?iso-8859-1?Q?KshftCnrXW951ejDLZ/4k96nF+JG0C8XdZ9Jndi4sL3eci99q9oxgMDiJl?=
 =?iso-8859-1?Q?6wBCKcP+BXyamGZd1nuxOrhL6jCHc4/sTf4bjIJTbCXBKq/2kInkPe9god?=
 =?iso-8859-1?Q?RMzmldi48l5LR2VO7rjCpmbyg/Nr0SBpCuGECMt14DACwqich4fwDqigxk?=
 =?iso-8859-1?Q?n0kcnmGIxNiJ/IbdzG37gN0UAyHnChFqFnQkrD3H5OwbYSdNENT3Li5Ewc?=
 =?iso-8859-1?Q?DJEeyvcUi9791p4S?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 07ae16a5-aaa0-433e-3c48-08df4efd65cd
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:17:15.0315
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB8092

If the primary superblock of a volume formatted with dmzadm is=0A=
corrupted, dmz_lookup_secondary_sb() fails to find the valid secondary=0A=
one in two cases:=0A=
=0A=
 - After the first iteration, sb[1].block is advanced to the next zone,=0A=
   but sb[1].zone is set to the zone that was just examined.  Unless=0A=
   the superblock is in the first zone that is searched, dmz_check_sb()=0A=
   then rejects it because it does not appear to be in the right zone.=0A=
   With 256 MiB zones, this affects volumes larger than about 8.8 TB,=0A=
   which need more than one zone per metadata set:=0A=
=0A=
     Invalid superblock position (is 131072 expected 65536)=0A=
=0A=
 - The number of random zones is used as the limit.  With multiple=0A=
   devices, the metadata is on the cache device instead, and nothing is=0A=
   searched at all if the zoned devices have no random zones.  Commit=0A=
   b38c0ad57f8e ("dm zoned: Fix metadata zone size check") fixed the=0A=
   same problem in dmz_check_sb().=0A=
=0A=
Set the block and the zone together at the start of each iteration, and=0A=
use the number of cache zones if there are multiple devices.=0A=
=0A=
This depends on the previous patch, which rejects superblocks that must=0A=
not be used for recovery.=0A=
=0A=
Fixes: a92fbc446d1a ("dm zoned: convert to xarray")=0A=
Fixes: 34f5affd04c4 ("dm zoned: separate random and cache zones")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 drivers/md/dm-zoned-metadata.c | 13 ++++++-------=0A=
 1 file changed, 6 insertions(+), 7 deletions(-)=0A=
=0A=
diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.=
c=0A=
index 91cc8d28e524..687573bbc091 100644=0A=
--- a/drivers/md/dm-zoned-metadata.c=0A=
+++ b/drivers/md/dm-zoned-metadata.c=0A=
@@ -1125,10 +1125,11 @@ static int dmz_read_sb(struct dmz_metadata *zmd, st=
ruct dmz_sb *sb, int set)=0A=
  */=0A=
 static int dmz_lookup_secondary_sb(struct dmz_metadata *zmd)=0A=
 {=0A=
-	unsigned int zone_nr_blocks =3D zmd->zone_nr_blocks;=0A=
+	unsigned int nr_zones =3D zmd->nr_devs > 1 ? zmd->nr_cache_zones :=0A=
+						   zmd->nr_rnd_zones;=0A=
 	struct dmz_mblock *mblk;=0A=
 	unsigned int zone_id =3D zmd->sb[0].zone->id;=0A=
-	int i;=0A=
+	unsigned int i;=0A=
 =0A=
 	/* Allocate a block */=0A=
 	mblk =3D dmz_alloc_mblock(zmd, 0);=0A=
@@ -1139,16 +1140,14 @@ static int dmz_lookup_secondary_sb(struct dmz_metad=
ata *zmd)=0A=
 	zmd->sb[1].sb =3D mblk->data;=0A=
 =0A=
 	/* Bad first super block: search for the second one */=0A=
-	zmd->sb[1].block =3D zmd->sb[0].block + zone_nr_blocks;=0A=
-	zmd->sb[1].zone =3D dmz_get(zmd, zone_id + 1);=0A=
 	zmd->sb[1].dev =3D zmd->sb[0].dev;=0A=
-	for (i =3D 1; i < zmd->nr_rnd_zones; i++) {=0A=
+	for (i =3D 1; i < nr_zones; i++) {=0A=
+		zmd->sb[1].block =3D zmd->sb[0].block + i * zmd->zone_nr_blocks;=0A=
+		zmd->sb[1].zone =3D dmz_get(zmd, zone_id + i);=0A=
 		if (dmz_read_sb(zmd, &zmd->sb[1], 1) !=3D 0)=0A=
 			break;=0A=
 		if (le32_to_cpu(zmd->sb[1].sb->magic) =3D=3D DMZ_MAGIC)=0A=
 			return 0;=0A=
-		zmd->sb[1].block +=3D zone_nr_blocks;=0A=
-		zmd->sb[1].zone =3D dmz_get(zmd, zone_id + i);=0A=
 	}=0A=
 =0A=
 	dmz_free_mblock(zmd, mblk);=0A=
